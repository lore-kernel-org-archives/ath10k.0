Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B1E606A31A
	for <ath10k@archiver.kernel.org>; Wed, 23 Dec 2026 16:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qcMOBZwW;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=p1TU5a+d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CAUIoqojYHtZ5ELOeZHtGoAJC+9xUTj+hA/2iFWWRaM=; b=qcMOBZwWYTbBtT
	UpK4NurRaDFlOHi/VgFTAmTH7hAu7g4qvnn4NEd3ouE/3naXdv3WyJdEuQ1dZOI1od85tMiQ3CqCD
	+mhHmzRBPMqaEGV6CYF65dKB4mucWooBnYBgoqGmxxRIc/xSiud4Ri7rolYztU+s+uGjfw3bplInU
	mC78y4UShaiZ1fQTJddV5jJH6e1VR+sSX+S+H2b4V0zUS1DIFMq/n0i1WuY8sDQNHQQz7jG14nXqy
	NQs1xfPmECWakraBPH3IuQQYR2GuYRKWuKmnxc7YGfSqmLcndY4tTVsVZxmqhjiMAdcKqE+DpOA7n
	bFGCTSXT/zjZQdvWYfXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOuX-0000000Dm2M-3X5l;
	Wed, 23 Dec 2026 16:09:53 +0000
Received: from mxd-3-711.seznam.cz ([2a02:598:96:8a00::1200:711])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOuT-0000000Dm0p-1b1e
	for ath10k@lists.infradead.org;
	Wed, 23 Dec 2026 16:09:52 +0000
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-lzmf6
	(smtpc-mxd-64cc55b57b-lzmf6 [2a02:598:96:8a00::1200:711])
	id 7a325dee84c6ef447abcd3f6;
	Wed, 23 Dec 2026 17:09:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798042161; bh=CAUIoqojYHtZ5ELOeZHtGoAJC+9xUTj+hA/2iFWWRaM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=p1TU5a+d65tOQcp+SN7wjNkl1+a1GDivyGNrtyY/ChuR1h6J9c4ETUDVOai5o8J6+
	 uyZLQH3M0BjfbBJpv3BXCXTw03aet8s/ZUaCD7qU7X25yOaXBzF5+CwMWtRYXDAp2M
	 nOHh9io0HON9ISy4nIawOUCL9CrVnmzhhI27rg3g43Z/sxK4GFo7jVjd4qFRak9mFD
	 dz3AabzMcudy6T/xv3eWUcs7ixleGXJDEvg6lXmqft8kd/NoaHNPxQE2GcoVfpi/zU
	 2+xaBW7/hoLEt+9RjZhVzv07ic6KP/9H0uQW/cHsUNwV72PsRFa3kbkGq83uuMEmG1
	 DneloVmd4p6xA==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-k67kg (szn-email-smtpd/2.1.9) with ESMTPSA
	id e1d0b28b-ce2e-4550-b0b8-fe2a779322bd;
	Wed, 23 Dec 2026 17:09:19 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: jjohnson@kernel.org,
	loic.poulain@oss.qualcomm.com
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	a.bondar@8devices.com,
	felix@kaechele.ca,
	david@ixit.cz,
	mick@yoxcu.de,
	Tomas Paukrt <tomaspaukrt@email.cz>
Subject: [PATCH ath-next v3 3/5] wifi: ath10k: usb: start the firmware only once
Date: Wed, 23 Dec 2026 17:08:32 +0100
Message-ID: <20261223160835.23435-4-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223160835.23435-1-tomaspaukrt@email.cz>
References: <20261223160835.23435-1-tomaspaukrt@email.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_080949_817183_E47A7666 
X-CRM114-Status: GOOD (  29.76  )
X-Spam-Score: -2.1 (--)
X-BeenThere: ath10k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath10k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath10k/>
List-Post: <mailto:ath10k@lists.infradead.org>
List-Help: <mailto:ath10k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath10k>,
 <mailto:ath10k-request@lists.infradead.org?subject=subscribe>
Sender: "ath10k" <ath10k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ath10k core starts the firmware during the registration to read the
capabilities and again whenever the interface is brought up. A QCA9377
USB target cannot do that. The running firmware does not accept BMI
commands and only a cold reset brings the target back to the boot
loader, but the reset makes it leave the bus and enumerate again as a
new device. A warm reset keeps it on the bus, but the OTP program hangs
when it is executed again.

Keep the firmware of USB devices running from the registration until
the device is unregistered. It is not suspended before it is stopped,
because a suspended target ignores the reset.

Reset the target in power_down and wait for the disconnect, otherwise a
driver loaded right after the unload binds to the stale device and fails
to probe it. As the firmware cannot be restarted in place, reset the
target also on a firmware crash and when the interface fails to start,
and let the device be probed again. The same applies to a failure during
the registration. Refuse the UTF mode for the same reason and reset the
target on shutdown, so that the firmware does not keep running across a
reboot.

Tested-on: QCA9377 hw1.1 USB 0.0.0.111
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.c     | 36 ++++++++++++++-
 drivers/net/wireless/ath/ath10k/core.h     |  8 ++++
 drivers/net/wireless/ath/ath10k/hw.h       |  1 +
 drivers/net/wireless/ath/ath10k/mac.c      | 12 +++--
 drivers/net/wireless/ath/ath10k/testmode.c |  6 +++
 drivers/net/wireless/ath/ath10k/usb.c      | 54 ++++++++++++++++++++++
 drivers/net/wireless/ath/ath10k/usb.h      |  1 +
 7 files changed, 114 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index 25dbb418f49d..20dfc23ac91a 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -2628,6 +2628,12 @@ static void ath10k_core_restart(struct work_struct *work)
 
 	switch (ar->state) {
 	case ATH10K_STATE_ON:
+		if (ath10k_is_usb_bus(ar)) {
+			ar->state = ATH10K_STATE_WEDGED;
+			ath10k_warn(ar, "firmware cannot be restarted, resetting the target\n");
+			ath10k_hif_power_down(ar);
+			break;
+		}
 		ar->state = ATH10K_STATE_RESTARTING;
 		ath10k_halt(ar);
 		ath10k_scan_finish(ar);
@@ -3007,6 +3013,10 @@ int ath10k_core_start(struct ath10k *ar, enum ath10k_firmware_mode mode,
 
 	lockdep_assert_held(&ar->conf_mutex);
 
+	/* the firmware started during the registration is still running */
+	if (ath10k_is_usb_bus(ar) && ar->state != ATH10K_STATE_OFF)
+		return 0;
+
 	clear_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags);
 
 	ar->running_fw = fw;
@@ -3358,7 +3368,8 @@ void ath10k_core_stop(struct ath10k *ar)
 
 	/* try to suspend target */
 	if (ar->state != ATH10K_STATE_RESTARTING &&
-	    ar->state != ATH10K_STATE_UTF)
+	    ar->state != ATH10K_STATE_UTF &&
+	    !ath10k_is_usb_bus(ar))
 		ath10k_wait_for_suspend(ar, WMI_PDEV_SUSPEND_AND_DISABLE_INTR);
 
 	ath10k_hif_stop(ar);
@@ -3370,6 +3381,18 @@ void ath10k_core_stop(struct ath10k *ar)
 }
 EXPORT_SYMBOL(ath10k_core_stop);
 
+static void ath10k_core_stop_once(struct ath10k *ar)
+{
+	if (!ath10k_is_usb_bus(ar))
+		return;
+
+	mutex_lock(&ar->conf_mutex);
+	ath10k_core_stop(ar);
+	mutex_unlock(&ar->conf_mutex);
+
+	ath10k_hif_power_down(ar);
+}
+
 /* mac80211 manages fw/hw initialization through start/stop hooks. However in
  * order to know what hw capabilities should be advertised to mac80211 it is
  * necessary to load the firmware (and tear it down immediately since start
@@ -3504,6 +3527,13 @@ static int ath10k_core_probe_fw(struct ath10k *ar)
 	}
 
 	ath10k_debug_print_boot_info(ar);
+
+	/* keep the firmware running if it cannot be started a second time */
+	if (ath10k_is_usb_bus(ar)) {
+		mutex_unlock(&ar->conf_mutex);
+		return 0;
+	}
+
 	ath10k_core_stop(ar);
 
 	mutex_unlock(&ar->conf_mutex);
@@ -3589,6 +3619,7 @@ static void ath10k_core_register_work(struct work_struct *work)
 err_unregister_mac:
 	ath10k_mac_unregister(ar);
 err_release_fw:
+	ath10k_core_stop_once(ar);
 	ath10k_core_free_firmware_files(ar);
 err:
 	/* TODO: It's probably a good idea to release device from the driver
@@ -3630,6 +3661,9 @@ void ath10k_core_unregister(struct ath10k *ar)
 	 */
 	ath10k_mac_unregister(ar);
 
+	/* stop the firmware kept running since the registration */
+	ath10k_core_stop_once(ar);
+
 	ath10k_testmode_destroy(ar);
 
 	ath10k_core_free_firmware_files(ar);
diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireless/ath/ath10k/core.h
index d403458e359f..86d55b30e924 100644
--- a/drivers/net/wireless/ath/ath10k/core.h
+++ b/drivers/net/wireless/ath/ath10k/core.h
@@ -1337,6 +1337,14 @@ static inline bool ath10k_peer_stats_enabled(struct ath10k *ar)
 	return false;
 }
 
+/* The USB target cannot be reset without leaving the bus, so the firmware
+ * is kept running from the registration to the unregistration.
+ */
+static inline bool ath10k_is_usb_bus(struct ath10k *ar)
+{
+	return ar->hif.bus == ATH10K_BUS_USB;
+}
+
 extern unsigned int ath10k_frame_mode;
 extern unsigned long ath10k_coredump_mask;
 
diff --git a/drivers/net/wireless/ath/ath10k/hw.h b/drivers/net/wireless/ath/ath10k/hw.h
index 91adb8bcdfa5..c6cdc7dc3bca 100644
--- a/drivers/net/wireless/ath/ath10k/hw.h
+++ b/drivers/net/wireless/ath/ath10k/hw.h
@@ -898,6 +898,7 @@ ath10k_is_rssi_enable(struct ath10k_hw_params *hw,
 #define SOC_RESET_CONTROL_SI0_RST_MASK		ar->regs->soc_reset_control_si0_rst_mask
 #define SOC_RESET_CONTROL_CE_RST_MASK		ar->regs->soc_reset_control_ce_rst_mask
 #define SOC_RESET_CONTROL_CPU_WARM_RST_MASK	0x00000040
+#define SOC_RESET_CONTROL_COLD_RST_MASK		0x00000100
 #define SOC_CPU_CLOCK_OFFSET			0x00000020
 #define SOC_CPU_CLOCK_STANDARD_LSB		0
 #define SOC_CPU_CLOCK_STANDARD_MASK		0x00000003
diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index 9501aa15fcea..a6ad308333ed 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -4817,8 +4817,12 @@ void ath10k_halt(struct ath10k *ar)
 	ath10k_scan_finish(ar);
 	ath10k_peer_cleanup_all(ar);
 	ath10k_stop_radar_confirmation(ar);
-	ath10k_core_stop(ar);
-	ath10k_hif_power_down(ar);
+
+	/* stop the firmware unless it can be started only once */
+	if (!ath10k_is_usb_bus(ar)) {
+		ath10k_core_stop(ar);
+		ath10k_hif_power_down(ar);
+	}
 
 	spin_lock_bh(&ar->data_lock);
 	list_for_each_entry(arvif, &ar->arvifs, list)
@@ -5379,7 +5383,9 @@ static int ath10k_start(struct ieee80211_hw *hw)
 	return 0;
 
 err_core_stop:
-	ath10k_core_stop(ar);
+	/* stop the firmware unless it can be started only once */
+	if (!ath10k_is_usb_bus(ar))
+		ath10k_core_stop(ar);
 
 err_power_down:
 	ath10k_hif_power_down(ar);
diff --git a/drivers/net/wireless/ath/ath10k/testmode.c b/drivers/net/wireless/ath/ath10k/testmode.c
index 282ae6e20c8e..48d0ef43ecc3 100644
--- a/drivers/net/wireless/ath/ath10k/testmode.c
+++ b/drivers/net/wireless/ath/ath10k/testmode.c
@@ -353,6 +353,12 @@ static int ath10k_tm_cmd_utf_start(struct ath10k *ar, struct nlattr *tb[])
 		goto err;
 	}
 
+	/* the running firmware cannot be replaced by the UTF firmware */
+	if (ath10k_is_usb_bus(ar)) {
+		ret = -EOPNOTSUPP;
+		goto err;
+	}
+
 	if (WARN_ON(ar->testmode.utf_mode_fw.fw_file.firmware != NULL)) {
 		/* utf image is already downloaded, it shouldn't be */
 		ret = -EEXIST;
diff --git a/drivers/net/wireless/ath/ath10k/usb.c b/drivers/net/wireless/ath/ath10k/usb.c
index c1ba30a1437d..45807498c433 100644
--- a/drivers/net/wireless/ath/ath10k/usb.c
+++ b/drivers/net/wireless/ath/ath10k/usb.c
@@ -707,9 +707,46 @@ static int ath10k_usb_hif_power_up(struct ath10k *ar,
 	return 0;
 }
 
+/* The running firmware does not accept BMI commands, so the target has to
+ * be cold reset before it can be probed again. The reset makes it leave
+ * the bus and enumerate as a new device.
+ */
+static void ath10k_usb_reset_target(struct ath10k *ar, bool wait)
+{
+	struct ath10k_usb *ar_usb = ath10k_usb_priv(ar);
+	__le32 val = cpu_to_le32(SOC_RESET_CONTROL_COLD_RST_MASK);
+	unsigned long timeout;
+	int ret;
+
+	if (!ar->bmi.done_sent || ar_usb->udev->state == USB_STATE_NOTATTACHED)
+		return;
+
+	ret = ath10k_usb_hif_diag_write(ar, RTC_SOC_BASE_ADDRESS +
+					SOC_RESET_CONTROL_ADDRESS,
+					&val, sizeof(val));
+	if (ret) {
+		ath10k_warn(ar, "failed to reset the target: %d\n", ret);
+		return;
+	}
+
+	if (!wait)
+		return;
+
+	/* wait for the disconnect, the stale device must not be probed again */
+	timeout = jiffies + msecs_to_jiffies(ATH10K_USB_RESET_TIMEOUT_MS);
+	while (ar_usb->udev->state != USB_STATE_NOTATTACHED) {
+		if (time_after(jiffies, timeout)) {
+			ath10k_warn(ar, "target did not leave the bus after the reset\n");
+			return;
+		}
+		msleep(20);
+	}
+}
+
 static void ath10k_usb_hif_power_down(struct ath10k *ar)
 {
 	ath10k_usb_flush_all(ar);
+	ath10k_usb_reset_target(ar, true);
 }
 
 #ifdef CONFIG_PM
@@ -1071,6 +1108,22 @@ static void ath10k_usb_disconnect(struct usb_interface *interface)
 	ath10k_core_destroy(ar_usb->ar);
 }
 
+static void ath10k_usb_shutdown(struct usb_interface *interface)
+{
+	struct ath10k_usb *ar_usb = usb_get_intfdata(interface);
+	struct ath10k *ar;
+
+	if (!ar_usb)
+		return;
+
+	ar = ar_usb->ar;
+
+	/* a firmware left running would fail the probe after the reboot */
+	mutex_lock(&ar->conf_mutex);
+	ath10k_usb_reset_target(ar, false);
+	mutex_unlock(&ar->conf_mutex);
+}
+
 #ifdef CONFIG_PM
 
 static int ath10k_usb_pm_suspend(struct usb_interface *interface,
@@ -1114,6 +1167,7 @@ static struct usb_driver ath10k_usb_driver = {
 	.suspend = ath10k_usb_pm_suspend,
 	.resume = ath10k_usb_pm_resume,
 	.disconnect = ath10k_usb_disconnect,
+	.shutdown = ath10k_usb_shutdown,
 	.id_table = ath10k_usb_ids,
 	.supports_autosuspend = true,
 	.soft_unbind = 1,
diff --git a/drivers/net/wireless/ath/ath10k/usb.h b/drivers/net/wireless/ath/ath10k/usb.h
index 517afbd73764..47ed1bad81a6 100644
--- a/drivers/net/wireless/ath/ath10k/usb.h
+++ b/drivers/net/wireless/ath/ath10k/usb.h
@@ -13,6 +13,7 @@
 #define TX_URB_COUNT               32
 #define RX_URB_COUNT               32
 #define ATH10K_USB_RX_BUFFER_SIZE  4096
+#define ATH10K_USB_RESET_TIMEOUT_MS 3000
 
 #define ATH10K_USB_PIPE_INVALID ATH10K_USB_PIPE_MAX
 
-- 
2.43.0


