Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A4D606A32F
	for <ath10k@archiver.kernel.org>; Thu, 10 Dec 2026 20:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ibda8PBi;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=tZMtCL7O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FzSN3re6pzX5sKe0Vc3qmvsr04yOUvwZ05R+dNPMIKM=; b=Ibda8PBiAvZfoV
	O0MKIUugc/cHgHqWRruHEHvQt4Q5pDauhPXdhRvFmgpcyoLAanqusAxJp2yvDAbRDQUqXeiVTCJPq
	PSR4+Dd4Z7F7Gh6QTGtbra0PEStwauMZAGIqhvq6sSl9zu8YkF7Y9QiTp8FiPWBDcKJT0U+rSD74b
	pSUzN+WzR6YaZHlELAasNWGwItjstR5fOuSR+fOZm7OXgV7S5O1YZhY8gMIwY8DrSlONC2bDV5GNS
	cmRqikdkWnsldXvqdEDA5Gd4P317re1FJW81MdnvnNaP7QBm9XyOiZISHiVBU3tHuJxQbunwY1aVz
	iVu/iKWlF9heb4oQm4CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbl8Y-0000000GbIq-1TtQ;
	Thu, 10 Dec 2026 20:53:10 +0000
Received: from morty.yoxcu.de ([194.36.144.171])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbl8T-0000000GbFp-1Dkr
	for ath10k@lists.infradead.org;
	Thu, 10 Dec 2026 20:53:07 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3D3BC1D87BB7;
	Thu, 10 Dec 2026 21:53:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1796935983; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=FzSN3re6pzX5sKe0Vc3qmvsr04yOUvwZ05R+dNPMIKM=;
	b=tZMtCL7OHcO5NfJq/FTrWCaW05gWUijfcpo+1LaVer7HzJD0us4+UVh41YU7wV0x9N0jFK
	4bL5UeBWczLh5CyDx+4BI/S9LSO4nqzlVPfC19xj+r+zRlPAsPGuP+e16at/i1njVjdRWG
	JBURINmHNafOrRbKo2sgiqFwDPSXSeSCFoU9ATTIqpJjrLjkjojfIEAJz1MpGbKu6wkqRs
	naAsYxJNokC58+u/zgW1m+vof9MGkpXmLi6++u8J+XuH3L2CnJo2MnkrtSgzXapNJFU4kx
	yVQLsfjM5K9z7qHq5u7p8yylCHOXLL58Dp4hFFQdxh/jG6AOkNw54jn0NxAgPA==
From: Michael Auer <mick@yoxcu.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Shunsuke Nagashima <shunsuke@nagashi.ma>,
	linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Michael Auer <mick@yoxcu.de>
Subject: [PATCH ath-next 2/2] wifi: ath10k: stop a station vdev before taking it down
Date: Thu, 10 Dec 2026 21:52:51 +0100
Message-ID: <20261210205251.1753951-3-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210205251.1753951-1-mick@yoxcu.de>
References: <20261210205251.1753951-1-mick@yoxcu.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_125305_631311_043E4F77 
X-CRM114-Status: GOOD (  19.68  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a station disconnect ath10k sends WMI_VDEV_DOWN from
ath10k_bss_disassoc() while the vdev is still started, and
WMI_VDEV_STOP later from ath10k_mac_op_unassign_vif_chanctx().
Qualcomm's own driver for these chips tears a station vdev down the
other way round: VDEV_STOP, wait for the stopped event, then
VDEV_DOWN. ath10k already does that for a station vdev that never
came up.

On a OnePlus 6 (WCN3990) the firmware keeps the radio on the old home
channel after the ath10k order: the pdev cycle, rx clear and rx frame
counters (fw_stats) keep running while the host is suspended, and the
WLAN firmware in the modem DSP never lets the modem power-collapse.
The phone then draws 100-270 mA in suspend instead of about 20 mA,
until the next association or until the vdev is deleted (interface
down/up).

Bring every station vdev down after the stop in
ath10k_mac_op_unassign_vif_chanctx(), and keep the down in
ath10k_bss_disassoc() only for a vdev that is up but not started.
mac80211 releases the channel context of a station after it
disassociated, so the down is not lost. The was_up flag is no longer
needed.

20 minutes of suspend after a disconnect, modem sleep share from
qcom_stats and current of the sleeps of 60 s or more from the fuel
gauge:

  without this patch   modem asleep 0 %       100-270 mA
  with this patch      modem asleep 81 %      18-20 mA
  associated           modem asleep 85-89 %   about 20 mA

Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1

Signed-off-by: Michael Auer <mick@yoxcu.de>
---
 drivers/net/wireless/ath/ath10k/core.h |  2 --
 drivers/net/wireless/ath/ath10k/mac.c  | 35 +++++++++++---------------
 2 files changed, 14 insertions(+), 23 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireless/ath/ath10k/core.h
index 373b84082128..dfee432615eb 100644
--- a/drivers/net/wireless/ath/ath10k/core.h
+++ b/drivers/net/wireless/ath/ath10k/core.h
@@ -605,8 +605,6 @@ struct ath10k_vif {
 	union {
 		struct {
 			u32 uapsd;
-			/* vdev was brought up since it was last started */
-			bool was_up;
 		} sta;
 		struct {
 			/* 512 stations */
diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index 53c3551ec5f0..acb6e8a84dce 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -3169,7 +3169,6 @@ static void ath10k_bss_assoc(struct ieee80211_hw *hw,
 	}
 
 	arvif->is_up = true;
-	arvif->u.sta.was_up = true;
 
 	ath10k_mac_set_sar_power(ar);
 
@@ -3204,20 +3203,17 @@ static void ath10k_bss_disassoc(struct ieee80211_hw *hw,
 		ath10k_warn(ar, "failed to recalc txbf for vdev %i: %d\n",
 			    arvif->vdev_id, ret);
 
-	/* During hw restart reconfiguration, mac80211 replays disassociation
-	 * for a station with a pending connection attempt. The vdev is started
-	 * but not up, and the AP peer exists. A down then asserts at least
-	 * WCN3990 firmware.
+	/* A started station vdev is brought down after it is stopped, in
+	 * ath10k_mac_op_unassign_vif_chanctx(). This also covers the
+	 * disassociation that mac80211 replays during hw restart
+	 * reconfiguration for a pending connection attempt, while the AP peer
+	 * still exists.
 	 */
-	if (arvif->is_up) {
+	if (!arvif->is_started && arvif->is_up) {
 		ret = ath10k_wmi_vdev_down(ar, arvif->vdev_id);
 		if (ret)
 			ath10k_warn(ar, "failed to down vdev %i: %d\n",
 				    arvif->vdev_id, ret);
-	} else {
-		ath10k_dbg(ar, ATH10K_DBG_MAC,
-			   "mac vdev %i disassoc bssid %pM skip down (not up)\n",
-			   arvif->vdev_id, arvif->bssid);
 	}
 
 	arvif->def_wep_key_idx = -1;
@@ -9021,9 +9017,6 @@ ath10k_mac_op_assign_vif_chanctx(struct ieee80211_hw *hw,
 
 	arvif->is_started = true;
 
-	if (arvif->vdev_type == WMI_VDEV_TYPE_STA)
-		arvif->u.sta.was_up = false;
-
 	ret = ath10k_mac_vif_setup_ps(arvif);
 	if (ret) {
 		ath10k_warn(ar, "failed to update vdev %i ps: %d\n",
@@ -9107,15 +9100,15 @@ ath10k_mac_op_unassign_vif_chanctx(struct ieee80211_hw *hw,
 		ath10k_warn(ar, "failed to stop vdev %i: %d\n",
 			    arvif->vdev_id, ret);
 
-	/* A connection attempt that fails before the vdev is up never reaches
-	 * ath10k_bss_disassoc(), so the station vdev would be stopped without
-	 * ever being brought down. At least WCN3990 firmware then holds the
-	 * Auth frames of the next attempt for about 20 seconds. Bring it down
-	 * here, after the peer is gone and the vdev is stopped: a down while
-	 * the peer still exists asserts the firmware.
+	/* Bring a station vdev down after it is stopped, whether or not it
+	 * came up, as Qualcomm's own driver does. With a down before the stop,
+	 * at least WCN3990 firmware keeps the radio on the old channel, and
+	 * without a down it holds the Auth frames of the next attempt for
+	 * about 20 seconds. The peer is gone by now: a down while the peer
+	 * still exists asserts the firmware.
 	 */
-	if (arvif->vdev_type == WMI_VDEV_TYPE_STA && !arvif->u.sta.was_up) {
-		ath10k_dbg(ar, ATH10K_DBG_MAC, "mac vdev %i down (never up)\n",
+	if (arvif->vdev_type == WMI_VDEV_TYPE_STA) {
+		ath10k_dbg(ar, ATH10K_DBG_MAC, "mac vdev %i down after stop\n",
 			   arvif->vdev_id);
 
 		ret = ath10k_wmi_vdev_down(ar, arvif->vdev_id);
-- 
2.43.0


