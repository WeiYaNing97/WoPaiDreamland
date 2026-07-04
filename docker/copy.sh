#!/bin/sh

# 复制项目的文件到对应docker路径，便于一键生成镜像。
usage() {
	echo "Usage: sh copy.sh"
	exit 1
}


# copy sql
echo "begin copy sql "
cp ../sql/ry_20260402.sql ./mysql/db
cp ../sql/ry_config_20260311.sql ./mysql/db

# copy html
echo "begin copy html "
cp -r ../wopaidreamland-ui/dist/** ./nginx/html/dist


# copy jar
echo "begin copy wopaidreamland-gateway "
cp ../wopaidreamland-gateway/target/wopaidreamland-gateway.jar ./ruoyi/gateway/jar

echo "begin copy wopaidreamland-auth "
cp ../wopaidreamland-auth/target/wopaidreamland-auth.jar ./ruoyi/auth/jar

echo "begin copy wopaidreamland-visual "
cp ../wopaidreamland-visual/wopaidreamland-monitor/target/wopaidreamland-visual-monitor.jar  ./ruoyi/visual/monitor/jar

echo "begin copy wopaidreamland-modules-system "
cp ../wopaidreamland-modules/wopaidreamland-system/target/wopaidreamland-modules-system.jar ./ruoyi/modules/system/jar

echo "begin copy wopaidreamland-modules-file "
cp ../wopaidreamland-modules/wopaidreamland-file/target/wopaidreamland-modules-file.jar ./ruoyi/modules/file/jar

echo "begin copy wopaidreamland-modules-job "
cp ../wopaidreamland-modules/wopaidreamland-job/target/wopaidreamland-modules-job.jar ./ruoyi/modules/job/jar

echo "begin copy wopaidreamland-modules-gen "
cp ../wopaidreamland-modules/wopaidreamland-gen/target/wopaidreamland-modules-gen.jar ./ruoyi/modules/gen/jar

