# Azure Bastion Standard

Azure Bastion Standard SKU を単独でデプロイするための Bicep テンプレートプロジェクト。ブラウザではなくネイティブクライアント（az CLI / RDP / SSH）からトンネル接続することを前提とする。

## Language

**Bastion Host**:
Azure Bastion リソース本体 (`Microsoft.Network/bastionHosts`)。Standard SKU 固定。
_Avoid_: Bastion サーバー、踏み台サーバー

**Dedicated VNet**:
Bastion のみを収容する Virtual Network。Hub/Spoke 構成の Hub VNet ではなく、Bastion 専用として作成する。
_Avoid_: Hub VNet、共有 VNet

**AzureBastionSubnet**:
Bastion Host が要求する専用サブネット。名前は `AzureBastionSubnet` に固定（Azure の要件）。最小プレフィックスは /26。
_Avoid_: Bastion サブネット、踏み台サブネット

**Scale Unit**:
Standard SKU のスループット容量単位。1 ユニット = 最大 25 並列セッション。2〜50 の範囲でパラメータ化する。
_Avoid_: インスタンス数、ノード数

**Native Client**:
`az network bastion tunnel` や RDP/SSH ネイティブクライアントでトンネル接続する Standard SKU の機能。このプロジェクトでは有効化を前提とする。
_Avoid_: トンネリング、Tunneling（外部ドキュメント参照時は除く）

**Public IP**:
Bastion Host に付与するパブリック IP アドレス。SKU は Standard、割当は Static に固定（Azure の要件）。
_Avoid_: パブリック IP アドレス（冗長）、静的 IP
