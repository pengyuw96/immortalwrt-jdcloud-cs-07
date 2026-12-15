# SPDX-License-Identifier: MIT OR Apache-2.0
# Carried over from the previous CS-07 build (phantun 0.8.1-r1): both binaries, no init scripts.

include $(TOPDIR)/rules.mk

PKG_NAME:=phantun
PKG_VERSION:=0.8.1
PKG_RELEASE:=1

PKG_SOURCE:=phantun-$(PKG_VERSION).tar.gz
PKG_SOURCE_URL:=https://codeload.github.com/dndx/phantun/tar.gz/v$(PKG_VERSION)?
PKG_HASH:=fc435fa909f5410c482bde89d3b03b42a21f4e6314595400cf010c272ef8c023

PKG_LICENSE:=MIT OR Apache-2.0
PKG_LICENSE_FILES:=LICENSE
PKG_MAINTAINER:=dndx <dndx@mail.ustc.edu.cn>

PKG_BUILD_DEPENDS:=rust/host

include $(INCLUDE_DIR)/package.mk
include $(TOPDIR)/feeds/packages/lang/rust/rust-package.mk

define Package/phantun
  SECTION:=net
  CATEGORY:=Network
  SUBMENU:=Web Servers/Proxies
  TITLE:=Phantun UDP over fake TCP client and server
  URL:=https://github.com/dndx/phantun
  DEPENDS:=+kmod-tun
endef

define Build/Compile
	$(call Build/Compile/Cargo,phantun)
endef

define Package/phantun/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/bin/client $(1)/usr/bin/phantun_client
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/bin/server $(1)/usr/bin/phantun_server
endef

$(eval $(call BuildPackage,phantun))
