%--------------------------------------------------------------------------------
% Project Title : Dynamic Truss Analysis for Bridge Under Moving Load
% Student Name  : AmirHoseinRezaee
% Student ID    : 403541474
% University    : Iran University of Science and Technology
% Date          : July 11, 2025
% Description   : This program calculates member forces in a bridge truss
%                 subjected to a moving 12 kN truck load with 22.5m axle spacing.
%                 Special focus on BH and GH members for max tension/compression.
%--------------------------------------------------------------------------------

clear; clc;

% پارامترها
positions = 0:0.25:17.25;
num_positions = length(positions);
GH_forces = zeros(num_positions, 1);
BH_forces = zeros(num_positions, 1);

for i = 1:num_positions
    current_x = positions(i);
    [forces, ~] = tahlil_kharpa(current_x);
    GH_forces(i) = forces(15); % GH عضو 15ام
    BH_forces(i) = forces(5);  % BH عضو 5ام
end

[max_GH, idx_max_GH] = max(GH_forces);
[min_BH, idx_min_BH] = min(BH_forces);
[max_BH, idx_max_BH] = max(BH_forces);

fprintf('\n----- نتایج نهایی -----\n');
fprintf('حداکثر کشش GH: %.3f kN در x = %.2f m\n', max_GH, positions(idx_max_GH));
fprintf('حداکثر کشش BH: %.3f kN در x = %.2f m\n', max_BH, positions(idx_max_BH));
fprintf('حداکثر فشار BH: %.3f kN در x = %.2f m\n', min_BH, positions(idx_min_BH));

% رسم نمودار
figure;
plot(positions, GH_forces, 'k-', 'LineWidth', 1.5); hold on;
plot(positions, BH_forces, 'g-', 'LineWidth', 1.5);
xlabel('موقعیت کامیون (m)');
ylabel('نیرو (kN)');
title('نمودار نیرو در اعضای GH و BH');
legend('GH', 'BH'); grid on;

% ذخیره در Excel
T = table(positions', GH_forces, BH_forces, ...
    'VariableNames', {'x', 'GH', 'BH'});
writetable(T, 'natayej_kharpa.xlsx');
fprintf('\nExcel ذخیره شد.\n');

% ---- تابع‌ها (Local Functions) ---- %
function [member_forces, force_types] = tahlil_kharpa(x_position)
    fasele_mahvar = 2.25;
    andaze_segment = 3.75;
    ertefa_kharpa = 5.00;
    L = 4 * andaze_segment;
    charkh_force = 3;

    x2 = x_position - fasele_mahvar;
    theta = atan(ertefa_kharpa / andaze_segment);

    members = {'AB','AF','BF','BG','BH','BC','CH','CD','DH','DI','DJ','DE','EJ','FG','GH','HI','IJ'};
    num_members = length(members);
    member_forces = zeros(num_members, 1);
    force_types = strings(num_members, 1);

    if x_position >= 0 && x_position < fasele_mahvar
        react_chap = charkh_force * (L - x_position) / L;
        react_rast = charkh_force * x_position / L;
    elseif x_position >= fasele_mahvar && x_position <= L
        react_chap = charkh_force * (L - x_position) / L + charkh_force * (L - x2) / L;
        react_rast = charkh_force * x_position / L + charkh_force * x2 / L;
    elseif x_position > L && x2 <= L
        react_chap = charkh_force * (L - x2) / L;
        react_rast = charkh_force * x2 / L;
    else
        react_chap = 0;
        react_rast = 0;
    end

    [F_A, F_B, F_C, F_D, F_E] = calculate_nodal_forces(x_position, x2, andaze_segment, charkh_force);

    syms AB AF BF BG BH BC CH CD DH DI DJ DE EJ FG GH HI IJ
    eqs = [ ...
        AB == 0;
        F_A + AF == 0;
        FG + BF * cos(theta) == 0;
        react_chap + AF + BF * sin(theta) == 0;
        FG - GH == 0;
        BG == 0;
        BC + BH * cos(theta) - BF * cos(theta) - AB == 0;
        BG + BH * sin(theta) + BF * sin(theta) + F_B == 0;
        CD - BC == 0;
        F_C + CH == 0;
        HI - GH + DH * cos(theta) - BH * cos(theta) == 0;
        DH * sin(theta) + BH * sin(theta) + CH == 0;
        IJ - HI == 0;
        DI == 0;
        DE - CD + DJ * cos(theta) - DH * cos(theta) == 0;
        F_D + DI + DJ * sin(theta) + DH * sin(theta) == 0;
        F_E + EJ == 0;
    ];

    vars = [AB, AF, BF, BG, BH, BC, CH, CD, DH, DI, DJ, DE, EJ, FG, GH, HI, IJ];
    S = solve(eqs, vars);

    for j = 1:num_members
        val = S.(members{j});
        if ~isempty(val)
            fval = double(val);
            member_forces(j) = fval;
            if fval > 0
                force_types(j) = "کششی";
            elseif fval < 0
                force_types(j) = "فشاری";
            else
                force_types(j) = "صفر";
            end
        else
            member_forces(j) = NaN;
            force_types(j) = "تعریف‌نشده";
        end
    end
end

function [F_A, F_B, F_C, F_D, F_E] = calculate_nodal_forces(x, x2, Lp, W)
F_A = 0; F_B = 0; F_C = 0; F_D = 0; F_E = 0;
    if 0 <= x && x < 2.25
        F_A = W * ((Lp - x) / Lp);
        F_B = W * (x / Lp);
    elseif 2.25 <= x && x < 3.75
        F_A = W * ((Lp - x) / Lp) + W * ((Lp - x2) / Lp);
        F_B = W * (x / Lp) + W * (x2 / Lp);
    elseif 3.75 <= x && x < 6
        F_A = W * ((Lp - x2) / Lp);
        F_B = W * (x2 / Lp) + W * ((7.5 - x) / Lp);
        F_C = W * ((x - Lp) / Lp);
    elseif 6 <= x && x < 7.5
        F_B = W * ((7.5 - x) / Lp) + W * ((7.5 - x2) / Lp);
        F_C = W * ((x - Lp) / Lp) + W * ((x2 - Lp) / Lp);
    elseif 7.5 <= x && x < 9.75
        F_B = W * ((7.5 - x2) / Lp);
        F_C = W * ((x2 - Lp) / Lp) + W * ((11.25 - x) / Lp);
        F_D = W * ((x - 7.5) / Lp);
    elseif 9.75 <= x && x < 11.25
        F_C = W * ((11.25 - x) / Lp) + W * ((11.25 - x2) / Lp);
        F_D = W * ((x - 7.5) / Lp) + W * ((x2 - 7.5) / Lp);
    elseif 11.25 <= x && x < 13.5
        F_C = W * ((11.25 - x2) / Lp);
        F_D = W * ((x2 - 7.5) / Lp) + W * ((15 - x) / Lp);
        F_E = W * ((x - 11.25) / Lp);
    elseif 13.5 <= x && x <= 15
        F_D = W * ((15 - x) / Lp) + W * ((15 - x2) / Lp);
        F_E = W * ((x - 11.25) / Lp) + W * ((x2 - 11.25) / Lp);
    elseif 15 < x && x <= 17.25
        F_D = W * ((15 - x2) / Lp);
        F_E = W * ((x2 - 11.25) / Lp);
    end
end