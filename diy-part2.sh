echo "set paste" >> ~/.vimrc


sudo -E apt-get update
sudo -E apt-get -y install opencc

sudo apt install libcurl4-openssl-dev libssl-dev
cp -r $GITHUB_WORKSPACE/package/* $GITHUB_WORKSPACE/x-wrt/package/

cd  $GITHUB_WORKSPACE/x-wrt/package/                              
#tar xvf kmod-dvb-combo.6.18.44.tar                                
#git revert --no-edit $(git log --grep="use admin as the default" -n 1 --format="%H")
#‎cat   $GITHUB_WORKSPACE/x-wrt/package/base-files/files/etc/shadow‎|grep admin
#cp $GITHUB_WORKSPACE/patches/Makefile.scons $GITHUB_WORKSPACE/x-wrt/package/feeds/packages/scons/Makefile
cd $GITHUB_WORKSPACE/x-wrt/
git clone https://github.com/tvheadend/tvheadend.git
cp -r $GITHUB_WORKSPACE/x-wrt/tvheadend/.git $GITHUB_WORKSPACE/x-wrt/package/tvheadend/files/
rm -r feeds/packages/multimedia/tvheadend
ln -s $GITHUB_WORKSPACE/lede/feeds/luci/applications/luci-app-nlbwmon $GITHUB_WORKSPACE/x-wrt/package/
#rm $GITHUB_WORKSPACE/x-wrt/feeds/packages/lang/rust/patches/0003-bump-libc-deps-to-0.2.146.patch


#cp $GITHUB_WORKSPACE/patches/swconfig* $GITHUB_WORKSPACE/x-wrt/target/linux/generic/files/drivers/net/phy/
#cp $GITHUB_WORKSPACE/patches/Makefile.rust  $GITHUB_WORKSPACE/x-wrt/package/feeds/packages/rust/Makefile
#cp $GITHUB_WORKSPACE/patches/Makefile.ruby  $GITHUB_WORKSPACE/x-wrt/feeds/packages/lang/ruby/Makefile
#cp $GITHUB_WORKSPACE/patches/422.patch $GITHUB_WORKSPACE/patches/x-wrt/package/kernel/mwlwifi/patches/

cp $GITHUB_WORKSPACE/patches/0003-mutils_time.patch $GITHUB_WORKSPACE/x-wrt/package/feeds/packages/mailsend/patches/
#cp $GITHUB_WORKSPACE/patches/060-binutils.patch $GITHUB_WORKSPACE/x-wrt/feeds/packages/multimedia/ffmpeg/patches/
cp $GITHUB_WORKSPACE/patches/030-h264-mips.patch $GITHUB_WORKSPACE/x-wrt/feeds/packages/multimedia/ffmpeg/patches/
#cp $GITHUB_WORKSPACE/patches/Makefile.libconfig  $GITHUB_WORKSPACE/x-wrt/package/feeds/packages/libconfig/Makefile
cp $GITHUB_WORKSPACE/patches/Makefile.libx264 $GITHUB_WORKSPACE/x-wrt/package/feeds/packages/libx264/Makefile
cp $GITHUB_WORKSPACE/patches/Makefile.pdnsd-alt $GITHUB_WORKSPACE/x-wrt/package/feeds/small/pdnsd-alt/Makefile
#cp $GITHUB_WORKSPACE/patches/Makefile.pdnsd-alt $GITHUB_WORKSPACE/x-wrt/package/pdnsd-alt/Makefile
cp $GITHUB_WORKSPACE/patches/Makefile.simple-obfs $GITHUB_WORKSPACE/x-wrt/package/feeds/small/simple-obfs/Makefile
cp $GITHUB_WORKSPACE/patches/Makefile.simple-obfs $GITHUB_WORKSPACE/x-wrt/package/simple-obfs/Makefile
#rm $GITHUB_WORKSPACE/x-wrt/target/linux/ramips/patches-6.12/995-0001-hwnat-add-natflow-flow-offload-support.patch
cp $GITHUB_WORKSPACE/patches/Makefile.ss $GITHUB_WORKSPACE/x-wrt/package/feeds/small/shadowsocks-libev/Makefile
#mkdir $GITHUB_WORKSPACE/x-wrt/feeds/packages/net/atftp/patches
#cp $GITHUB_WORKSPACE/patches/000*Fix*atftp*  $GITHUB_WORKSPACE/x-wrt/feeds/packages/net/atftp/patches/

#mkdir $GITHUB_WORKSPACE/x-wrt/package/luci-app-nlbwmon/po/zh-tw
#/usr/bin/opencc -i $GITHUB_WORKSPACE/x-wrt/package/luci-app-nlbwmon/po/zh-cn/nlbwmon.po -o $GITHUB_WORKSPACE/x-wrt/package/luci-app-nlbwmon/po/zh-tw/nlbwmon.po 


#cp $GITHUB_WORKSPACE/patches/Makefile.coreutils $GITHUB_WORKSPACE/x-wrt/feeds/packages/utils/coreutils/Makefile
#cp $GITHUB_WORKSPACE/patches/10?-* $GITHUB_WORKSPACE/x-wrt/package/libs/mbedtls/patches
#cp $GITHUB_WORKSPACE/patches/Config.in.mbedtls $GITHUB_WORKSPACE/x-wrt/package/libs/mbedtls/Config.in
#cp $GITHUB_WORKSPACE/patches/Makefile.mbedtls $GITHUB_WORKSPACE/x-wrt/package/libs/mbedtls/Makefile                                                                                                                                                                      
#rm -rf $GITHUB_WORKSPACE/x-wrt/package/libs/mbedtls/patches/100-fix-gcc14-build.patch



cp -r $GITHUB_WORKSPACE/lede/feeds/luci/applications/luci-app-turboacc $GITHUB_WORKSPACE/x-wrt/package/
mkdir $GITHUB_WORKSPACE/x-wrt/package/luci-app-turboacc/po/zh_Hant
ln -s $GITHUB_WORKSPACE/lede/feeds/luci/applications/luci-app-ttyd $GITHUB_WORKSPACE/x-wrt/package/
ln -s $GITHUB_WORKSPACE/lede/feeds/packages/net/dnsforwarder $GITHUB_WORKSPACE/x-wrt/package/
#ln -s $GITHUB_WORKSPACE/lede/feeds/packages/net/pdnsd-alt $GITHUB_WORKSPACE/x-wrt/package/
git clone https://github.com/brvphoenix/wrtbwmon $GITHUB_WORKSPACE/x-wrt/package/wrtbwmon
git clone https://github.com/muink/luci-app-netdata $GITHUB_WORKSPACE/x-wrt/package/luci-app-netdata
cp $GITHUB_WORKSPACE/patches/Makefile.netdata $GITHUB_WORKSPACE/x-wrt/package/luci-app-netdata/Makefile
#cp $GITHUB_WORKSPACE/patches/Makefile.aria2 $GITHUB_WORKSPACE/x-wrt/feeds/packages/net/aria2/Makefile
git clone https://github.com/brvphoenix/luci-app-wrtbwmon $GITHUB_WORKSPACE/x-wrt/package/luci-app-wrtbwmon
git clone https://github.com/tty228/luci-app-wechatpush $GITHUB_WORKSPACE/x-wrt/package//luci-app-wechatpush

#mkdir $GITHUB_WORKSPACE/x-wrt/package//luci-app-wechatpush/po/zh_Hant
#/usr/bin/opencc -i $GITHUB_WORKSPACE/x-wrt/package/luci-app-wechatpush/po/zh_Hans/wechatpush.po -o $GITHUB_WORKSPACE/x-wrt/package/luci-app-wechatpush/po/zh_Hant/wechatpush.po
#sed -i 's/zh_Hans/zh_Hant/g' $GITHUB_WORKSPACE/x-wrt/package/luci-app-wechatpush/po/zh_Hant/wechatpush.po
sed -i 's/llvm=true/llvm=false/g' $GITHUB_WORKSPACE/x-wrt/feeds/packages/lang/rust/Makefile
sed -i 's/10d7c8083482800c816d2a781bfc5b3fe5343d88c1eec2b635c64a9996310c06/7fd5a503ffaa679e35118b6b578d1d31c9529e483939015426d40073adf6e594/g' $GITHUB_WORKSPACE/x-wrt/feeds/small/shadowsocks-rust/Makefile
cd $GITHUB_WORKSPACE/x-wrt/feeds/small/v2ray-plugin/
rm Makefile
wget https://raw.githubusercontent.com/kenzok8/small/82eac7940f75b6ed59523c728adca179ab001aaf/v2ray-plugin/Makefile
rm -rf $GITHUB_WORKSPACE/x-wrt/package/vlmcsd
unzip $GITHUB_WORKSPACE/vlmcsd.zip -d $GITHUB_WORKSPACE/x-wrt/package/

cd $GITHUB_WORKSPACE/ 
cp $GITHUB_WORKSPACE/patches/*.patch $GITHUB_WORKSPACE/x-wrt/
git clone https://github.com/sbwml/luci-app-alist x-wrt/package/alist
cp patches/alist.po x-wrt/package/alist/luci-app-alist/po/zh_Hans/
cp myconfig/config* x-wrt/
myconfig=x-wrt/.config
CONFIG_FILE0=myconfig/config.$ROUTER_MODEL.0
CONFIG_FILE1=myconfig/config.$ROUTER_MODEL.1
CONFIG_FILE2=myconfig/config.$ROUTER_MODEL.2

if  [ $KERNEL_VERSION  = "5.15" ]
then
cp -f $KERNEL_CONFIG.5.15 $KERNEL_CONFIG;cp myconfig/config.$ROUTER_MODEL.0.5_15 myconfig/config.$ROUTER_MODEL.0;cp myconfig/config.$ROUTER_MODEL.1.5_15 myconfig/config.$ROUTER_MODEL.1;cp myconfig/config.$ROUTER_MODEL.2.5_15 myconfig/config.$ROUTER_MODEL.2;cp myconfig/config.$ROUTER_MODEL.3.5_15 myconfig/config.$ROUTER_MODEL.3
fi
if [ $TVH == true ]; then CONFIG_FILE=$CONFIG_FILE0; cp $CONFIG_FILE $myconfig; cat myconfig/config.tvh.ffmpeg >> $myconfig; else CONFIG_FILE=$CONFIG_FILE2 && cp $CONFIG_FILE $myconfig; fi
echo `ls -alt $myconfig`;echo `ls -alt myconfig/config.$ROUTER_MODEL.?`
#rm -rf  $GITHUB_WORKSPACE/x-wrt/feeds/luci/applications/luci-app-filebrowser

git clone https://github.com/whzhni1/luci-app-harbor-file-pro.git
cp -rf luci-app-harbor-file-pro/luci-app-harbor-file-pro $GITHUB_WORKSPACE/x-wrt/package

# 1. 檢查並安裝 OpenCC
if ! command -v opencc >/dev/null 2>&1; then
    echo "找不到 OpenCC。正在安裝..."
    sudo apt-get update && sudo apt-get install -y opencc
fi

# 2. 定義要掃描的目錄
TARGET_PATHS="$GITHUB_WORKSPACE/x-wrt/package $GITHUB_WORKSPACE/x-wrt/feeds"

# 3. 初始化計數器
count_hans=0
count_cn=0
count_skipped=0

echo "=== 開始進行簡轉繁程序 ==="

for p in $TARGET_PATHS; do
    if [ -d "$p" ]; then
        echo "正在掃描目錄: $p"

        # 尋找所有 .po 檔案，並過濾路徑中包含 zh_Hans 或 zh-cn 的檔案
        find "$p" -type f -name "*.po" | grep -E "(/zh_Hans/|/zh-cn/)" | while read -r s; do
            d=""
            type=""

            # 依據資料夾名稱決定輸出的繁體資料夾
            case "$s" in
                *"/zh_Hans/"*)
                    d=$(echo "$s" | sed 's/\/zh_Hans\//\/zh_Hant\//g')
                    type="hans"
                    ;;
                *"/zh-cn/"*)
                    d=$(echo "$s" | sed 's/\/zh-cn\//\/zh_TW\//g')
                    type="cn"
                    ;;
            esac

            # 如果路徑匹配成功
            if [ -n "$d" ]; then
                # 【新增檢查】：如果目標繁體檔案已經存在，則跳過不處理
                if [ -f "$d" ]; then
                    count_skipped=$((count_skipped + 1))
                else
                    # 建立新資料夾並執行轉換
                    mkdir -p "$(dirname "$d")"
                    echo "轉換中: $s -> $d"
                    /usr/bin/opencc -i "$s" -o "$d" -c s2twp.json

                    # 記錄成功轉換次數
                    if [ "$type" = "hans" ]; then
                        count_hans=$((count_hans + 1))
                    elif [ "$type" = "cn" ]; then
                        count_cn=$((count_cn + 1))
                    fi
                fi

                # 將最新計數寫入暫存檔
                echo "$count_hans $count_cn $count_skipped" > /tmp/opencc_counts.tmp
            fi
        done
    fi
done

# 讀取最終統計數量
if [ -f /tmp/opencc_counts.tmp ]; then
    read -r final_hans final_cn final_skipped < /tmp/opencc_counts.tmp
    rm -f /tmp/opencc_counts.tmp
else
    final_hans=0
    final_cn=0
    final_skipped=0
fi

total=$((final_hans + final_cn))

echo "================================="
echo "=== 繁體語系檔案建置完成 ==="
echo "新轉換 zh_Hans -> zh_Hant 數量: $final_hans"
echo "新轉換 zh-cn   -> zh_TW   數量: $final_cn"
echo "已存在而跳過 (Skipped) 的檔案數: $final_skipped"
echo "本次成功新建立的檔案總數     : $total"
echo "================================="

cd /tmp/                                                                                                                                            
wget https://raw.githubusercontent.com/x-wrt/x-wrt/refs/heads/master/package/firmware/wireless-regdb/patches/600-custom-change-txpower-and-dfs.patch
wget https://raw.githubusercontent.com/x-wrt/x-wrt/refs/heads/master/package/firmware/wireless-regdb/patches/500-world-regd-5GHz.patch
mv /tmp/*.patch $GITHUB_WORKSPACE/x-wrt/package/firmware/wireless-regdb/patches/       
mv $GITHUB_WORKSPACE/patches/400-custom_hk-change-txpower-and-dfs.patch $GITHUB_WORKSPACE/x-wrt/package/firmware/wireless-regdb/patches/

cd $GITHUB_WORKSPACE/x-wrt/
mkdir dl
cd dl
#wget https://ftp.gnu.org/gnu/binutils/binutils-2.45.tar.xz
#wget https://fw0.koolcenter.com/binary/ddnsto/ddnsto-binary-3.0.4.tar.gz
#wget http://weike-iot.com:2211/rockchip/bsp/rk3568_OpenWRT/downloads/ddnsto-binary-3.0.4.tar.gz
ls -alt ddnsto*
cd ..
#mv package/feeds/video/wayland /tmp/

git apply -R --ignore-space-change --ignore-whitespace revert_set_default_root.patch 
#git apply -R --ignore-space-change --ignore-whitespace mtk_eth_soc1.patch
#git apply -R --ignore-space-change --ignore-whitespace mtk_eth_soc.patch
#git apply --ignore-space-change --ignore-whitespace netdata.patch                                                                                                                                                
git apply --ignore-space-change --ignore-whitespace ramips.patch
git apply --ignore-space-change --ignore-whitespace common.patch
#git apply --ignore-space-change --ignore-whitespace revert_set_default_root.patch
#git apply --ignore-space-change --ignore-whitespace 003-ramips-dts-newifi-d2-add-pci-realloc.patch
git apply --ignore-space-change --ignore-whitespace r619ac.patch
#cp reset_user_to_root.patch feeds/luci/
#cd feeds/luci
#git apply -R --ignore-space-change --ignore-whitespace reset_user_to_root.patch 

cd $GITHUB_WORKSPACE/x-wrt/
#find feeds/luci/ -name header.ut -exec grep -l -e "getspnam('admin')" -e "a admin" {} \; | while read f; do
 #   cp "$f" "$f.bak"
  #      sed -i \
   #                     -e "s/getspnam('admin')/getspnam('root')/g" \
    #                            -e "s/a admin/a root/g" \
     #                                   "$f"
      #      echo "Patched: $f"
    #done



cd $GITHUB_WORKSPACE/x-wrt/feeds/packages/

cd ../../
rm -r $GITHUB_WORKSPACE/x-wrt/package/feeds/small/pdnsd-alt
rm -r $GITHUB_WORKSPACE/x-wrt/package/small/pdnsd-alt

sudo rm -r $GITHUB_WORKSPACE/x-wrt/package/feeds/small/tcping 
sudo rm -r $GITHUB_WORKSPACE/x-wrt/package/small/tcping
sudo rm -rf $GITHUB_WORKSPACE/x-wrt/package/feeds/kenzo/luci-app-eqos
# ========== luci-app-eqos Makefile ............ ==========
EQOS_MK="$GITHUB_WORKSPACE/x-wrt/package/openwrt-packages/luci-app-eqos/Makefile"
if [ -f "$EQOS_MK" ]; then
    sed -i 's|\./files/|./root/|g' "$EQOS_MK"
    # ...... hotplug.d/iface ............root ........................
    sed -i '/hotplug\.d\/iface/d' "$EQOS_MK"
    echo "......... luci-app-eqos Makefile"
fi
unzip  $GITHUB_WORKSPACE/iCast.zip -d $GITHUB_WORKSPACE/x-wrt/package/kernel/
#cp $GITHUB_WORKSPACE/patches/Makefile.eqos $GITHUB_WORKSPACE/x-wrt/feeds/kenzo/luci-app-eqos/Makefile
sed -i 's|TARGET_LDFLAGS:=-L\$(STAGING_DIR)/usr/lib/libxcrypt \$(TARGET_LDFLAGS)|& -lintl|' $GITHUB_WORKSPACE/x-wrt/package/feeds/packages/shadow/Makefile
#sed -i '/define KernelPackage\/dvb-usb-cxusb/,/endef/ { s/\($(call AddDepends\/dvb-usb,.*\))/\1 +kmod-video-videobuf2 +kmod-video-videobuf2-vmalloc)/ }'  $GITHUB_WORKSPACE/x-wrt/package/kernel/linux/modules/dvb.mk
#sed -i '/define KernelPackage\/dvb-core/,/endef/ { s/\(DEPENDS:=.*\)/\1 +kmod-video-core/ }' $GITHUB_WORKSPACE/x-wrt/package/kernel/linux/modules/dvb.mk
# 1. 將 Makefile 中的 PKG_VERSION 從 4.3.6 改為 4.3.7
sed -i 's/PKG_VERSION:=4.3.6/PKG_VERSION:=4.3.7/g' $GITHUB_WORKSPACE/x-wrt/feeds/packages/sound/shairport-sync/Makefile

# 2. 將 PKG_HASH 替換為 4.3.7 對應的正確 Hash 值
sed -i 's/PKG_HASH:=f100ed80938ff63d305a260b0f0dd32d012ea9b64884b2802d46d862923439b8/PKG_HASH:=47eed73f267fca55946111314f5c94c5/g' $GITHUB_WORKSPACE/x-wrt/feeds/packages/sound/shairport-sync/Makefile

#mkdir $GITHUB_WORKSPACE/x-wrt/feeds/packages/sound/shairport-sync/patches/
#cp  $GITHUB_WORKSPACE/patches/020-ffmpeg7-compatibility.patch $GITHUB_WORKSPACE/x-wrt/feeds/packages/sound/shairport-sync/patches/

#if [ -e $GITHUB_WORKSPACE/patches/999-Z-0036-dsa-drop-more-bridge-offload.patch ]; then
#cp $GITHUB_WORKSPACE/patches/999-Z-0036-dsa-drop-more-bridge-offload.patch $GITHUB_WORKSPACE/x-wrt/target/linux/generic/hack-6.12/
#fi
#cp -f $GITHUB_WORKSPACE/patches/mt7620.mk $GITHUB_WORKSPACE/x-wrt/target/linux/ramips/image/
sed -i '/define Device\/lenovo_newifi-y1/,/endef/ s/DEVICE_PACKAGES := kmod-mt76x2 kmod-usb2/DEVICE_PACKAGES :=kmod-usb2/' target/linux/ramips/image/mt7620.mk
if [ "$KERNEL_CONFIG_DIR" = "x-wrt/target/linux/ramips/mt7620" ]; then
  sed -i '/^[[:space:]]*ppp \\$/d; /^[[:space:]]*ppp-mod-pppoe$/d'  $GITHUB_WORKSPACE/x-wrt/include/target.mk
  #cp $GITHUB_WORKSPACE/patches/mt7620a_zte_q7.dts $GITHUB_WORKSPACE/x-wrt/target/linux/ramips/dts/
fi
sed -i 's/TARGET_CFLAGS +=/TARGET_CFLAGS += -Wno-error=unterminated-string-initialization/g' $GITHUB_WORKSPACE/x-wrt/feeds/packages/net/nginx/Makefile

cd  $GITHUB_WORKSPACE/x-wrt

# Fix protobuf-29.5 tail-call compilation error on MIPS (GCC 15)
mkdir -p feeds/packages/libs/protobuf/protobuf/patches
cat << 'EOF' > feeds/packages/libs/protobuf/protobuf/patches/999-fix-mips-musttail.patch
--- a/src/google/protobuf/port_def.inc
+++ b/src/google/protobuf/port_def.inc
@@ -226,7 +226,7 @@
 #ifdef PROTOBUF_TAILCALL
 #error PROTOBUF_TAILCALL was previously defined
 #endif
-#if ABSL_HAVE_CPP_ATTRIBUTE(clang::musttail) && !defined(__arm__) &&  \
+#if ABSL_HAVE_CPP_ATTRIBUTE(clang::musttail) && !defined(__arm__) && !defined(__mips__) &&  \
     !defined(_ARCH_PPC) && !defined(__wasm__) &&                      \
     !(defined(_MSC_VER) && defined(_M_IX86)) && !defined(__i386__)
 // Compilation fails on ARM32: b/195943306
EOF

cp $GITHUB_WORKSPACE/patches/1589.patch  $GITHUB_WORKSPACE/x-wrt/feeds/packages/utils/ttyd/patches/

#mkdir $GITHUB_WORKSPACE/x-wrt/package/kernel/mt76/patches
#cp $GITHUB_WORKSPACE/patches/999-mt76-do-not-mask-negative-mcu-cmd.patch  $GITHUB_WORKSPACE/x-wrt/package/kernel/mt76/patches/
#cp $GITHUB_WORKSPACE/patches/999-mt76-do-not-mask-negative-mcu-cmd.patch  $GITHUB_WORKSPACE/x-wrt/package/kernel/mt76/patches/patches-mediatek-6.18/

#rm -rf $GITHUB_WORKSPACE/x-wrt/package/kernel/mt76/*
#cp $GITHUB_WORKSPACE/patches/Makefile.mt76 $GITHUB_WORKSPACE/x-wrt/package/kernel/mt76/Makefile 

#cp $GITHUB_WORKSPACE/patches/003-ramips-dts-newifi-d2-add-pci-realloc.patch  $GITHUB_WORKSPACE/x-wrt/target/linux/ramips/patches-6.18/ 
#cp $GITHUB_WORKSPACE/patches/001-pci-mt7621-add-init-ports-sleep.patch  $GITHUB_WORKSPACE/x-wrt/target/linux/ramips/patches-6.18/
#cp $GITHUB_WORKSPACE/x-wrt/target/linux/mediatek/files-natflow-6.18/drivers/net/ethernet/mediatek/* $GITHUB_WORKSPACE/x-wrt/build_dir/target-mipsel_24kc_musl/linux-ramips_mt7621/linux-*/drivers/net/ethernet/mediatek/
 
exit 0
