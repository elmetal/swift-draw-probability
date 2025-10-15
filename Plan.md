# Swift Draw Probability Library 実装計画

## 概要
デッキからカードをドローする際の確率を計算するSwiftライブラリ。
複数の要求条件を満たす確率を効率的に計算する。

## 要求仕様
- **デッキ**: 残り枚数 `x` 枚のデッキ
- **ドロー**: `n` 枚をドロー
- **要求条件**: 「特定のカードをm枚以上引く」という条件が複数存在
- **計算対象**: すべての要求条件を同時に満たす確率

## 数学的背景
ハイパージオメトリック分布を使用した組み合わせ論的確率計算

## アーキテクチャ設計

### 1. コア型定義

#### `CardRequirement`
```swift
/// 単一の要求条件を表す構造体
struct CardRequirement {
    let cardName: String        // 特定のカード名
    let availableCount: Int     // デッキ内の利用可能枚数
    let requiredCount: Int      // 必要最小枚数
}
```

#### `DrawProbabilityCalculator`
```swift
/// 確率計算の主要クラス
class DrawProbabilityCalculator {
    let deckSize: Int          // デッキの総枚数
    let drawCount: Int         // ドロー枚数
    
    init(deckSize: Int, drawCount: Int)
    
    /// 複数要求を満たす確率を計算
    func calculateProbability(requirements: [CardRequirement]) -> Double
    
    /// 単一要求を満たす確率を計算（補助関数）
    func calculateSingleRequirement(_ requirement: CardRequirement) -> Double
}
```

### 2. 数学的計算モジュール

#### `CombinatoricsHelper`
```swift
/// 組み合わせ計算のヘルパークラス
class CombinatoricsHelper {
    /// nCr の計算（組み合わせ）
    static func combination(_ n: Int, _ r: Int) -> Double
    
    /// ハイパージオメトリック確率の計算
    static func hypergeometric(
        population: Int,      // 母集団サイズ
        success: Int,         // 成功状態の数
        sample: Int,          // サンプルサイズ
        draws: Int           // 成功回数
    ) -> Double
}
```

### 3. 高度な確率計算

#### `MultiRequirementSolver`
```swift
/// 複数要求の確率計算エンジン
class MultiRequirementSolver {
    /// 包除原理を使用した正確な確率計算
    func exactProbability(
        deckSize: Int,
        drawCount: Int,
        requirements: [CardRequirement]
    ) -> Double
    
    /// モンテカルロシミュレーションによる近似計算
    func approximateProbability(
        deckSize: Int,
        drawCount: Int,
        requirements: [CardRequirement],
        iterations: Int = 100000
    ) -> Double
}
```

## 実装フェーズ

### フェーズ 1: 基本実装
1. **コア型定義**: `CardRequirement`, `DrawProbabilityCalculator`
2. **基本数学関数**: 組み合わせ計算、階乗計算
3. **単一要求確率計算**: ハイパージオメトリック分布
4. **基本テスト**: 単純なケースでの動作確認

### フェーズ 2: 複数要求対応
1. **包除原理実装**: 複数要求の正確な確率計算
2. **効率化**: 重複計算の削減、メモ化
3. **エラーハンドリング**: 無効な入力値の検証
4. **統合テスト**: 複雑なシナリオでのテスト

### フェーズ 3: 最適化・拡張
1. **モンテカルロシミュレーション**: 大規模問題の近似解
2. **パフォーマンス最適化**: 計算効率の向上
3. **API設計の洗練**: 使いやすいインターフェース
4. **ドキュメント整備**: 使用例、API仕様書

### フェーズ 4: 応用機能
1. **条件付き確率**: 部分的な情報がある場合の計算
2. **期待値計算**: 各要求を満たす期待値
3. **感度分析**: パラメータ変更による影響分析
4. **可視化サポート**: 確率分布のグラフ表示用データ生成

## テスト戦略

### 単体テスト
- 数学関数の正確性（組み合わせ、階乗等）
- 境界値テスト（0枚、全枚数等）
- エラーケース（無効な入力値）

### 統合テスト
- 既知の確率問題での検証
- 手計算可能な小規模問題での確認
- モンテカルロとの結果比較

### パフォーマンステスト
- 大規模問題での実行時間測定
- メモリ使用量の監視
- 計算精度の検証

## ファイル構成

```
Sources/swift-draw-probability/
├── DrawProbabilityCalculator.swift     # メインAPI
├── CardRequirement.swift               # 基本型定義
├── CombinatoricsHelper.swift          # 数学計算
├── MultiRequirementSolver.swift       # 複数要求解決
├── MonteCarloSimulator.swift          # シミュレーション
└── Extensions/
    ├── Double+Statistics.swift        # 統計拡張
    └── Array+Combinations.swift       # 配列拡張

Tests/swift-draw-probabilityTests/
├── BasicCalculationTests.swift        # 基本計算テスト
├── ComplexRequirementTests.swift      # 複雑要求テスト
├── PerformanceTests.swift            # パフォーマンステスト
└── IntegrationTests.swift            # 統合テスト
```

## 使用例

```swift
// デッキ設定: 40枚のデッキから7枚ドロー
let calculator = DrawProbabilityCalculator(deckSize: 40, drawCount: 7)

// 要求条件
let requirements = [
    CardRequirement(cardName: "ブラック・マジシャン", availableCount: 3, requiredCount: 1),
    CardRequirement(cardName: "青眼の白龍", availableCount: 3, requiredCount: 1),
    CardRequirement(cardName: "死者蘇生", availableCount: 1, requiredCount: 1)
]

// 確率計算
let probability = calculator.calculateProbability(requirements: requirements)
print("すべての要求を満たす確率: \(probability)")
```

## マイルストーン

- **Week 1**: フェーズ1完了（基本実装）
- **Week 2**: フェーズ2完了（複数要求対応）
- **Week 3**: フェーズ3完了（最適化）
- **Week 4**: フェーズ4完了（応用機能）、ドキュメント整備

## リスクと対策

### 数値精度問題
- **リスク**: 大きな数値での精度低下
- **対策**: Decimal型の使用、対数計算の活用

### 計算複雑度
- **リスク**: 要求数増加による計算爆発
- **対策**: 近似アルゴリズム、効率的な剪定

### API設計
- **リスク**: 使いにくいインターフェース
- **対策**: プロトタイプでの早期検証、フィードバック収集
