include $(TOPDIR)/rules.mk

PKG_NAME:=cs07-12m-layout
PKG_RELEASE:=1
PKG_FLAGS:=nonshared

include $(INCLUDE_DIR)/package.mk

define Package/cs07-12m-layout
  SECTION:=base
  CATEGORY:=Base system
  TITLE:=RE-CS-07 existing GPT 12MiB layout safety and compatibility
  DEPENDS:=base-files
endef

define Package/cs07-12m-layout/description
 Marks RE-CS-07 images for the existing 12 MiB HLOS GPT layout (compat 2.0)
 and adds a read-only layout check to sysupgrade. It never writes GPT,
 partitions or the boot environment.
endef

define Build/Compile
endef

define Package/cs07-12m-layout/install
	$(INSTALL_DIR) $(1)/etc/board.d $(1)/lib/upgrade
	$(INSTALL_BIN) ./etc/board.d/05_cs07_12m_compat $(1)/etc/board.d/
	$(INSTALL_DATA) ./lib/upgrade/cs07-12m.sh $(1)/lib/upgrade/
endef

$(eval $(call BuildPackage,cs07-12m-layout))
