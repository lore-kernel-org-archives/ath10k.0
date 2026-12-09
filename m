Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BEC606A32F
	for <ath10k@archiver.kernel.org>; Wed,  9 Dec 2026 13:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q29xrxPe;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=ffU7DP06
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tmuC6lNoUdPtipPQ0mHqb66UuWNj2S9VRuy7gQQAHeg=; b=q29xrxPeh8Iv2+
	y87CoU3P3rTB+tRERdC8bkh3niYSw5sD/ptGr9AJzZxyDGAU5GW0CNxke/Zh4QZJXBnL6qzGc/oFl
	iL3Iw4mcaEfsPENrmk0qLGV1sRzvBgVXizgFhfQVGbrVfE0dKpYAit2J855SHpYjCoqwe38XIrzwQ
	yEMp0/lz4VZVyiVdUajkaPdhbuD5XUTptPGamei4yCIXx9oX/m31rlVsEK02FZD/kMqGEsxltrkNw
	+1BZeb8VcyS3H1ej5XVgjzotyPCQK5ks2bcUt9qsdS8jVbiSnOcnzWzPGI4cK3Y8bRd6VgmBeEvND
	yNZmISQe5sCvQL+/7MgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHpB-0000000C8ps-2Prh;
	Wed, 09 Dec 2026 13:35:13 +0000
Received: from morty.yoxcu.de ([2a03:4000:4d:ce0:247a:4aff:fec8:b5a6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHp8-0000000C8mY-3iNF
	for ath10k@lists.infradead.org;
	Wed, 09 Dec 2026 13:35:12 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 618EA1D87AF4;
	Wed, 09 Dec 2026 14:35:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1796823304; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=tmuC6lNoUdPtipPQ0mHqb66UuWNj2S9VRuy7gQQAHeg=;
	b=ffU7DP06W9cDMH0z9KX5Yy9giFHk4YmTXPfYgPGFKdOKV3afEWh431MmGmDiP8LyLAvVqd
	d82rKFOktslEe52THlOCi9DhYfXxHwMUwutyDEQCaT1Uss8qasGuputySp24fC7WVIqssA
	keoVpHRmP3WbAVZWTcrctx59Czhtq3R8WGAeH1p01t49/uYDzXKNbqOnadbPFtUO8Z6vXd
	rpxOtgA8Mi5J8wTadej+ZXgSbguO2vleSdEmwtpYgYxll2qUGxxfQ+Y6+uP8wYG6MAFyEp
	zs1IFCHik+w3/vJkzuBGSsPBSS2gyVN8ZEzurew9ybOOXTZWY19GVMpIk7LhEQ==
From: Michael Auer <mick@yoxcu.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Michael Auer <mick@yoxcu.de>
Subject: [PATCH v3 1/3] wifi: ath10k: add WoW wake reasons 28 to 38
Date: Wed,  9 Dec 2026 14:34:46 +0100
Message-ID: <20261209133448.1144601-2-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209133448.1144601-1-mick@yoxcu.de>
References: <20261209133448.1144601-1-mick@yoxcu.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_053511_109101_047CCAC5 
X-CRM114-Status: UNSURE (   8.91  )
X-CRM114-Notice: Please train this message.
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

ath10k's WoW wake reason enum stops at 27,
WOW_REASON_CLIENT_KICKOUT_EVENT. WCN3990 firmware also reports higher
reasons, for example 38 (WOW_REASON_ACTION_FRAME_RECV in Qualcomm's
fw-api), and the debug log then shows "wow wakeup host reason (null)".

Add reasons 28 to 38 with their fw-api names, and also print the
reason number, so a reason without a name is still visible.

Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1

Signed-off-by: Michael Auer <mick@yoxcu.de>
---
 drivers/net/wireless/ath/ath10k/wmi.c |  4 ++--
 drivers/net/wireless/ath/ath10k/wmi.h | 22 ++++++++++++++++++++++
 2 files changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless/ath/ath10k/wmi.c
index e57588c19c80..eca6bb189577 100644
--- a/drivers/net/wireless/ath/ath10k/wmi.c
+++ b/drivers/net/wireless/ath/ath10k/wmi.c
@@ -4673,8 +4673,8 @@ void ath10k_wmi_event_wow_wakeup_host(struct ath10k *ar, struct sk_buff *skb)
 		return;
 	}
 
-	ath10k_dbg(ar, ATH10K_DBG_WMI, "wow wakeup host reason %s\n",
-		   wow_reason(ev.wake_reason));
+	ath10k_dbg(ar, ATH10K_DBG_WMI, "wow wakeup host reason %d %s\n",
+		   ev.wake_reason, wow_reason(ev.wake_reason));
 }
 
 void ath10k_wmi_event_dcs_interference(struct ath10k *ar, struct sk_buff *skb)
diff --git a/drivers/net/wireless/ath/ath10k/wmi.h b/drivers/net/wireless/ath/ath10k/wmi.h
index 7f50a1de6b97..b59ec3728f13 100644
--- a/drivers/net/wireless/ath/ath10k/wmi.h
+++ b/drivers/net/wireless/ath/ath10k/wmi.h
@@ -7060,6 +7060,17 @@ enum wmi_wow_wake_reason {
 	WOW_REASON_DFS_PHYERR_RADADR_EVENT,
 	WOW_REASON_BEACON_RECV,
 	WOW_REASON_CLIENT_KICKOUT_EVENT,
+	WOW_REASON_NAN_EVENT,
+	WOW_REASON_EXTSCAN,
+	WOW_REASON_RSSI_BREACH_EVENT,
+	WOW_REASON_IOAC_REV_KA_FAIL_EVENT,
+	WOW_REASON_IOAC_SOCK_EVENT,
+	WOW_REASON_NLO_SCAN_COMPLETE,
+	WOW_REASON_PACKET_FILTER_MATCH,
+	WOW_REASON_ASSOC_RES_RECV,
+	WOW_REASON_REASSOC_REQ_RECV,
+	WOW_REASON_REASSOC_RES_RECV,
+	WOW_REASON_ACTION_FRAME_RECV,
 	WOW_REASON_DEBUG_TEST = 0xFF,
 };
 
@@ -7095,6 +7106,17 @@ static inline const char *wow_reason(enum wmi_wow_wake_reason reason)
 	C2S(WOW_REASON_DFS_PHYERR_RADADR_EVENT);
 	C2S(WOW_REASON_BEACON_RECV);
 	C2S(WOW_REASON_CLIENT_KICKOUT_EVENT);
+	C2S(WOW_REASON_NAN_EVENT);
+	C2S(WOW_REASON_EXTSCAN);
+	C2S(WOW_REASON_RSSI_BREACH_EVENT);
+	C2S(WOW_REASON_IOAC_REV_KA_FAIL_EVENT);
+	C2S(WOW_REASON_IOAC_SOCK_EVENT);
+	C2S(WOW_REASON_NLO_SCAN_COMPLETE);
+	C2S(WOW_REASON_PACKET_FILTER_MATCH);
+	C2S(WOW_REASON_ASSOC_RES_RECV);
+	C2S(WOW_REASON_REASSOC_REQ_RECV);
+	C2S(WOW_REASON_REASSOC_RES_RECV);
+	C2S(WOW_REASON_ACTION_FRAME_RECV);
 	C2S(WOW_REASON_DEBUG_TEST);
 	default:
 		return NULL;
-- 
2.43.0


