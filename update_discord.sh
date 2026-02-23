#!/bin/bash
# 1. 一時ディレクトリへ移動
cd /tmp
# 2. 公式サイトから最新の.debパッケージをダウンロード
echo "Discordの最新版をダウンロード中..."
wget -O discord.deb "https://discord.com/api/download?platform=linux&format=deb"
# 3. インストールを実行（パスワードを求められます）
echo "インストールを開始します..."
sudo apt install ./discord.deb -y
# 4. ダウンロードしたファイルを削除して掃除
rm discord.deb
echo "アップデートが完了しました！"