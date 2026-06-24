# Bastion 専用の Dedicated VNet を作成する

Azure Bastion は通常 Hub VNet に配置されるが、このプロジェクトでは Bastion のみを収容する Dedicated VNet を Bicep 内で新規作成する。Hub/Spoke 構成や既存 VNet との統合は対象外とし、単独でデプロイ・検証できるシンプルな構成を優先した。

## Considered Options

- **Hub VNet に相乗り**: 既存の Hub VNet を参照し、`AzureBastionSubnet` を追加する
- **Dedicated VNet を新規作成（採用）**: VNet ごと Bicep で管理し、Bastion に完結させる

## Consequences

- 本番環境で Hub/Spoke に組み込む場合は、このテンプレートをベースに VNet 部分を切り離すリファクタリングが必要になる
