Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59257606A31F
	for <ath10k@archiver.kernel.org>; Wed, 23 Dec 2026 16:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kyf5fzC1;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=puvyxrJa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VOXTIrLnID9EPmnl2tY1PZgGGNnEq9W468GmRz/6KP8=; b=Kyf5fzC1JkugHX
	7MjUszgLKEySgPiR1Y0uQc+V3lUcT1zMhfVi10lyugPpNxUi1i6XzCKK6U7vkrM1nxoV6luhw6g/V
	gcI61JjOjOWpkW+NQZy7xCKGvTlIReiLqq15/MlBkliJ8fsPZjltURN3XACOhE+NnZacMM1jxLRkN
	aNbYUpAdiVoLNTNkn9EUXBlBpH5PbiZs1hdPJ4nNsyQ8nt87viy8981ZO+BNflnOAtLFWCO5VT7/l
	hy0P+OOYyIzLhhDh1cxGPQBQlQ6M3UXXc8uvSa8VOQVx/dE52MOKOKp0hNVy/pw3b/yn6udDY8QP+
	t7un4vVVqFzK9cXgFzPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOua-0000000Dm48-02iK;
	Wed, 23 Dec 2026 16:09:56 +0000
Received: from mxd-1-a11.seznam.cz ([2a02:598:128:8a00::1000:a11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOuT-0000000Dm0q-1LaU
	for ath10k@lists.infradead.org;
	Wed, 23 Dec 2026 16:09:55 +0000
Received: from email.seznam.cz
	by smtpc-mxd-5dbf88b787-cbvv8
	(smtpc-mxd-5dbf88b787-cbvv8 [2a02:598:128:8a00::1000:a11])
	id 63371bb79dc3a91d63b995af;
	Wed, 23 Dec 2026 17:09:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798042156; bh=VOXTIrLnID9EPmnl2tY1PZgGGNnEq9W468GmRz/6KP8=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=puvyxrJahyXj+c+Gf8FR5MaQmolisPze0LiFAbhgjX7WsPCj05fnVz/PFKEszTpt1
	 yxXCgmMOCIl2buoKGQGZq4L8GyH1EMvZYkBTilockjpZ8HgM1KPBWk1LBYmYynFUCR
	 658GPfGDCRsL3dj3TvztllQJHLUEEkQbii4dGvRCviOlh8Cw39uLF23d6fM4d6Y256
	 2ZLR19UweFCQXYVo7r7XQ3RgcSnkIo+tQquEPknvJsXQCA64uYGCh3omsil73nmdMe
	 zYgdhkA8p3WWE8kMCRdv6t8jFMhvG6mJ+qWGmSSF7KTQnpOiy37puGf5zIWEyCkTYh
	 SJUoyQY3HGgxA==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-k67kg (szn-email-smtpd/2.1.9) with ESMTPSA
	id 265a6247-2fce-4101-915e-f54852cbf471;
	Wed, 23 Dec 2026 17:09:06 +0100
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
Subject: [PATCH ath-next v3 1/5] wifi: ath10k: complete key installation on WMI event
Date: Wed, 23 Dec 2026 17:08:30 +0100
Message-ID: <20261223160835.23435-2-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223160835.23435-1-tomaspaukrt@email.cz>
References: <20261223160835.23435-1-tomaspaukrt@email.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_080949_819746_47D8FC31 
X-CRM114-Status: GOOD (  13.49  )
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

Key installation waits for the HTT security indication, but some
firmware sends it late or not at all. QCA9377-7 (USB) sends it for a
group key up to 5 seconds after the installation and never for a
pairwise key deletion, so the wait times out and the station gets
disconnected:

  usb 1-1.1: failed to install key for vdev 0 peer c4:93:00:3b:6c:f9: -110
  wlan0: failed to set key (2, ff:ff:ff:ff:ff:ff) to hardware (-110)

QCA9379-3 (SDIO) shows the same issue on group rekeying and WCN3990 on
pairwise key deletion.

WMI_VDEV_INSTALL_KEY_COMPLETE_EVENTID arrives within a few milliseconds
for every key installation and deletion, so complete the wait on this
event. Once the firmware is known to send it, stop completing the wait
on the HTT security indication, so that a late indication cannot end
the wait for the next key.

The 10.x firmware branch does not have this event, so the HTT security
indication still completes the wait there.

Tested-on: QCA9377 hw1.1 USB 0.0.0.111
Tested-on: QCA9379-3 hw1.0 SDIO WLAN.NPL.1.6-00163-QCANPLSWPZ-1
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
Tested-by: Michael Auer <mick@yoxcu.de> # OnePlus 6 (WCN3990)
Tested-by: Felix Kaechele <felix@kaechele.ca>
---
 drivers/net/wireless/ath/ath10k/core.h   | 1 +
 drivers/net/wireless/ath/ath10k/htt_rx.c | 5 ++++-
 drivers/net/wireless/ath/ath10k/wmi.c    | 4 ++++
 3 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireless/ath/ath10k/core.h
index dfee432615eb..d403458e359f 100644
--- a/drivers/net/wireless/ath/ath10k/core.h
+++ b/drivers/net/wireless/ath/ath10k/core.h
@@ -1154,6 +1154,7 @@ struct ath10k {
 	u8 cfg_rx_chainmask;
 
 	struct completion install_key_done;
+	bool has_wmi_key_complete;
 
 	int last_wmi_vdev_start_status;
 	struct completion vdev_setup_done;
diff --git a/drivers/net/wireless/ath/ath10k/htt_rx.c b/drivers/net/wireless/ath/ath10k/htt_rx.c
index ab2d373b4750..179bb3c3574d 100644
--- a/drivers/net/wireless/ath/ath10k/htt_rx.c
+++ b/drivers/net/wireless/ath/ath10k/htt_rx.c
@@ -4180,7 +4180,10 @@ bool ath10k_htt_t2h_msg_handler(struct ath10k *ar, struct sk_buff *skb)
 			  __le16_to_cpu(ev->peer_id),
 			  !!(ev->flags & HTT_SECURITY_IS_UNICAST),
 			  MS(ev->flags, HTT_SECURITY_TYPE));
-		complete(&ar->install_key_done);
+
+		/* legacy key completion for firmware without the WMI event */
+		if (!READ_ONCE(ar->has_wmi_key_complete))
+			complete(&ar->install_key_done);
 		break;
 	}
 	case HTT_T2H_MSG_TYPE_RX_FRAG_IND: {
diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless/ath/ath10k/wmi.c
index 67be6e8171cd..6e97a92f078e 100644
--- a/drivers/net/wireless/ath/ath10k/wmi.c
+++ b/drivers/net/wireless/ath/ath10k/wmi.c
@@ -5339,6 +5339,10 @@ void ath10k_wmi_event_vdev_install_key_complete(struct ath10k *ar,
 						struct sk_buff *skb)
 {
 	ath10k_dbg(ar, ATH10K_DBG_WMI, "WMI_VDEV_INSTALL_KEY_COMPLETE_EVENTID\n");
+
+	/* rely on this event only, the HTT indication may come late or never */
+	WRITE_ONCE(ar->has_wmi_key_complete, true);
+	complete(&ar->install_key_done);
 }
 
 void ath10k_wmi_event_inst_rssi_stats(struct ath10k *ar, struct sk_buff *skb)
-- 
2.43.0


