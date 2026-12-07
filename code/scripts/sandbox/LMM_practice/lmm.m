%% CSV読み込み
T = readtable("eeg_thi_repeated_sample.csv");

% 被験者IDと領域をカテゴリとして扱う
T.subject_id = categorical(T.subject_id);
T.region = categorical(T.region, {'A', 'B', 'C'});

head(T)

%% 可視化

% 1人当たり、A,B,Cの3点の脳領域のパワーがある
%　その3点を線で結ぶ

figure;
hold on;

subjects = categories(T.subject_id);
for k = 1:numel(subjects)
    % この被験者の行だけを取り出し、A → B → C の順に並べる
    rows = T.subject_id == subjects{k};
    S = sortrows(T(rows, :), 'region');

    % 1本の線が1人分のEEGパワー
    plot(double(S.region), S.power, '-o', ...
        'Color', [0.60 0.60 0.60], 'MarkerSize', 3);
end

xticks(1:3);
xticklabels({'A', 'B', 'C'});
xlabel('領域');
ylabel('EEGパワー');
grid on;
hold off;

exportgraphics(gcf, 'subject_lines.png', 'Resolution', 300);

%% 領域ごとのTHIとEEGパワーの関係

regions = {'A', 'B', 'C'};

figure;
tiledlayout(1, 3);

for k = 1:numel(regions)
    % この領域だけを取り出す。1点が1人分
    S = T(T.region == regions{k}, :);

    nexttile;
    scatter(S.thi, S.power, 30, 'filled');
    hold on;

    % 点の傾向を見るために直線を引く
    p = polyfit(S.thi, S.power, 1);
    x = linspace(min(S.thi), max(S.thi), 100);
    plot(x, polyval(p, x), 'LineWidth', 1.5);

    % 傾きを比較しやすいように、全領域で軸の範囲をそろえる
    xlim([min(T.thi), max(T.thi)]);
    ylim([min(T.power), max(T.power)]);
    xlabel('THI');
    ylabel('EEGパワー');
    title(['領域 ' regions{k}]);
    grid on;
end

exportgraphics(gcf, 'region_thi x power.png', 'Resolution', 300);

%% ICC

% 被験者ごとの、ばらつきを見る
lme0 = fitlme(T, 'power ~ 1 + (1 | subject_id)', ...
    'FitMethod','REML');

% G{1} は被験者のランダム切片分散、varResidual は残差分散
[G, varResidual] = covarianceParameters(lme0);
varSubject = G{1}(1, 1);

% 全体の分散に占める被験者間分散の割合
icc = varSubject / (varSubject + varResidual);

fprintf('被験者間分散: %.4f\n', varSubject);
fprintf('残差分散:     %.4f\n', varResidual);
fprintf('ICC:         %.4f (%.1f%%)\n', icc, 100 * icc);

%% 領域のランダム傾きを入れたLMM

% THIを平均で中心化し、係数を「THIが10点高いときの差」にする
T.thi10_c = (T.thi - mean(T.thi)) / 10;

% 領域Aを基準に、B−AとC−Aのランダム傾きを作る
T.isB = double(T.region == 'B');
T.isC = double(T.region == 'C');

% 固定効果は領域×THIまで、ランダム効果は切片と領域の傾き
formula = 'power ~ region*thi10_c + (1 + isB + isC | subject_id)';

lme = fitlme(T, formula, ...
    'FitMethod', 'REML', ...
    'DummyVarCoding', 'effects', ...
    'CovariancePattern', 'Diagonal', ...
    'CheckHessian', true);

% ランダム効果の分散と残差分散を表示
[G, varResidual] = covarianceParameters(lme);
disp(G{1})
disp(varResidual)

[G, varResidual] = covarianceParameters(lme);

fprintf('ランダム切片の分散: %.6g\n', G{1}(1,1));
fprintf('B−Aの傾きの分散:   %.6g\n', G{1}(2,2));
fprintf('C−Aの傾きの分散:   %.6g\n', G{1}(3,3));
fprintf('残差分散:           %.6g\n', varResidual);

%% モデル再構成

% C−Aのランダム傾きを外し、B−Aの傾きは残す
formula_B = 'power ~ region*thi10_c + (1 + isB | subject_id)';

lme_B = fitlme(T, formula_B, ...
    'FitMethod', 'REML', ...
    'DummyVarCoding', 'effects', ...
    'CovariancePattern', 'Diagonal', ...
    'CheckHessian', true);

[G_B, varResidual_B] = covarianceParameters(lme_B);

fprintf('ランダム切片の分散: %.6g\n', G_B{1}(1,1));
fprintf('B−Aの傾きの分散:   %.6g\n', G_B{1}(2,2));
fprintf('残差分散:           %.6g\n', varResidual_B);

%% 採用候補のモデルで、固定効果の項ごとにF検定

% Satterthwaite法で自由度を出してる
anova_B = anova(lme_B, 'DFMethod', 'satterthwaite');
disp(anova_B);

%% 事後分析：THIの各水準で領域間のパワー差を検定

thiLevels = [18.5; 41; 57];
regions = ["A", "B", "C"];
pairs = [2 1; 3 1; 3 2];
pairNames = ["B-A"; "C-A"; "C-B"];

X = designMatrix(lme_B, 'Fixed');
beta = fixedEffects(lme_B);

% 各領域で、THIが最小・最大の観測行を取得する
lowRow = zeros(3, 1);
highRow = zeros(3, 1);
for j = 1:3
    rows = find(string(T.region) == regions(j));
    [~, low] = min(T.thi(rows));
    [~, high] = max(T.thi(rows));
    lowRow(j) = rows(low);
    highRow(j) = rows(high);
end

% 各THI水準で、3組のパワー差を計算・検定する
nTests = numel(thiLevels) * size(pairs, 1);
estimate = zeros(nTests, 1);
pRaw = zeros(nTests, 1);

for i = 1:numel(thiLevels)
    % 固定効果はTHIに対して線形なので、
    % 2つの観測行の間を補間して、指定THIでのデザイン行を作れる
    weight = (thiLevels(i) - T.thi(lowRow)) ./ ...
        (T.thi(highRow) - T.thi(lowRow));

    XatTHI = X(lowRow, :) + weight .* (X(highRow, :) - X(lowRow, :));

    for j = 1:size(pairs, 1)
        k = (i - 1) * size(pairs, 1) + j;

        % 例：C-Aなら、同じTHIでのCの行からAの行を引く
        H = XatTHI(pairs(j, 1), :) - XatTHI(pairs(j, 2), :);

        estimate(k) = H * beta;
        pRaw(k) = coefTest(lme_B, H, 0, ...
            'DFMethod', 'satterthwaite');
    end
end

% 9比較のp値をHolm法で補正
[pSorted, order] = sort(pRaw);
pHolm = zeros(nTests, 1);
pHolm(order) = min(1, cummax((nTests:-1:1)' .* pSorted));

results = table(repelem(thiLevels, 3), repmat(pairNames, 3, 1), ...
    estimate, pRaw, pHolm, pHolm < 0.05, ...
    'VariableNames', {'THI', 'Comparison', 'PowerDiff', ...
    'pRaw', 'pHolm', 'Significant'});
disp(results)