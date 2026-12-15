Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E1B606A31D
	for <ath10k@archiver.kernel.org>; Tue, 15 Dec 2026 20:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3MPK6XVH;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=TkGyZ/jE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Xjg6ByMEQlT7yH56TWPDkF+otCcnj9vRKbjwA0fd9NA=; b=3MPK6XVH7TqSGf
	MSLX4AOCkKCxOM0Ge6yksYhyve9DDUVsDTLuqWB1WEYmUqchOBsgXKdgdP/ECc3em3PLkJvTZYlxV
	Mq7YSBMIAPcWyIzBU9tsBdVmuSP+GrUm3xjrEOENNptIwe8OF7L/fGdXNVP5AaETuz7FuvnGZwize
	czNOADew2Iu2a9j5GKCIJ1912/91gRLhhFErvTm80nnutPvz5ZWQw5oT8O+4zbiMpGz62nPy/naTr
	qsmEW39/YuE1X9Pc1uhFsRW3TOF9QtAI/T0saQr7nG7Gsuh6N4npfMAllzQRs0++82VaoQfWFPadm
	YqwCEkq3Xg7oBoWsqvrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZSv-0000000BajZ-3fiJ;
	Tue, 15 Dec 2026 20:49:41 +0000
Received: from mxd-2-a10.seznam.cz ([2a02:598:64:8a00::1000:a10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZSq-0000000Bagk-0BLV
	for ath10k@lists.infradead.org;
	Tue, 15 Dec 2026 20:49:38 +0000
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-5nwbq
	(smtpc-mxd-64cc55b57b-5nwbq [2a02:598:64:8a00::1000:a10])
	id 1aae2014e45a92be1a20ae0c;
	Tue, 15 Dec 2026 21:49:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797367756; bh=Xjg6ByMEQlT7yH56TWPDkF+otCcnj9vRKbjwA0fd9NA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=TkGyZ/jESPBMcGM+sUfhXThpg85EZwW9CXRzWPCTy3gcBEEt5OZ945RBeQEQ3bAh6
	 0TV4vmQf5XWEvimvICI9vW/1CXQt788n2HIzEhenHnUNi8Gf+GMDneI+pJYinyu9rF
	 Nrn0zGwXFhKPOLRkYY/74gjK0IRozcqHGvaShB3pgXRd28NQUSM7NbRd5F8kF/gaaR
	 0snypq7byd6/Jfblr9u1Skw5lmIQ6kBSiI+lilhOh1espFWn3nWdRDIDQi6E44oYbb
	 N6wkwped/YLlw6zH0uWInwYwsWeTf1RLHVlEcn2ywJplSAngUnmkET97tDn4od7m55
	 4Q8YWYfq7YvmA==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-d844dc688-9l6df (szn-email-smtpd/2.1.8) with ESMTPA
	id bb06928b-0085-478c-aeb2-cc32361052c7;
	Tue, 15 Dec 2026 21:49:15 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	loic.poulain@oss.qualcomm.com,
	a.bondar@8devices.com,
	felix@kaechele.ca,
	david@ixit.cz,
	Tomas Paukrt <tomaspaukrt@email.cz>
Subject: [PATCH ath-next v2 1/5] wifi: ath10k: complete key installation on WMI event
Date: Tue, 15 Dec 2026 21:48:22 +0100
Message-ID: <20261215204826.32040-2-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215204826.32040-1-tomaspaukrt@email.cz>
References: <20261215204826.32040-1-tomaspaukrt@email.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_124936_904835_6FFBD426 
X-CRM114-Status: GOOD (  12.35  )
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

QCA9379-3 (SDIO) shows the same issue on group rekeying.

WMI_VDEV_INSTALL_KEY_COMPLETE_EVENTID arrives within a millisecond for
every key installation and deletion, so complete the wait on this event.
Once the firmware is known to send it, stop completing the wait on the
HTT security indication, so that a late indication cannot end the wait
for the next key. Firmware without this event is not affected.

Tested-on: QCA9377 hw1.1 USB 0.0.0.111
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/net/wireless/ath/ath10k/core.h   | 1 +
 drivers/net/wireless/ath/ath10k/htt_rx.c | 3 ++-
 drivers/net/wireless/ath/ath10k/wmi.c    | 4 ++++
 3 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireless/ath/ath10k/core.h
index dfee432615eb..1d325b4e4203 100644
--- a/drivers/net/wireless/ath/ath10k/core.h
+++ b/drivers/net/wireless/ath/ath10k/core.h
@@ -1154,6 +1154,7 @@ struct ath10k {
 	u8 cfg_rx_chainmask;
 
 	struct completion install_key_done;
+	bool install_key_wmi;
 
 	int last_wmi_vdev_start_status;
 	struct completion vdev_setup_done;
diff --git a/drivers/net/wireless/ath/ath10k/htt_rx.c b/drivers/net/wireless/ath/ath10k/htt_rx.c
index ab2d373b4750..72dc3d928168 100644
--- a/drivers/net/wireless/ath/ath10k/htt_rx.c
+++ b/drivers/net/wireless/ath/ath10k/htt_rx.c
@@ -4180,7 +4180,8 @@ bool ath10k_htt_t2h_msg_handler(struct ath10k *ar, struct sk_buff *skb)
 			  __le16_to_cpu(ev->peer_id),
 			  !!(ev->flags & HTT_SECURITY_IS_UNICAST),
 			  MS(ev->flags, HTT_SECURITY_TYPE));
-		complete(&ar->install_key_done);
+		if (!READ_ONCE(ar->install_key_wmi))
+			complete(&ar->install_key_done);
 		break;
 	}
 	case HTT_T2H_MSG_TYPE_RX_FRAG_IND: {
diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless/ath/ath10k/wmi.c
index 67be6e8171cd..3192647e8816 100644
--- a/drivers/net/wireless/ath/ath10k/wmi.c
+++ b/drivers/net/wireless/ath/ath10k/wmi.c
@@ -5339,6 +5339,10 @@ void ath10k_wmi_event_vdev_install_key_complete(struct ath10k *ar,
 						struct sk_buff *skb)
 {
 	ath10k_dbg(ar, ATH10K_DBG_WMI, "WMI_VDEV_INSTALL_KEY_COMPLETE_EVENTID\n");
+
+	/* the HTT security indication may come late or not at all */
+	WRITE_ONCE(ar->install_key_wmi, true);
+	complete(&ar->install_key_done);
 }
 
 void ath10k_wmi_event_inst_rssi_stats(struct ath10k *ar, struct sk_buff *skb)
-- 
2.43.0


