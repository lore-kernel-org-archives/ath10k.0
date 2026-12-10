Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36836606A327
	for <ath10k@archiver.kernel.org>; Thu, 10 Dec 2026 20:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ijhzT5u/;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=WYNLngIQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ug7s/ndgTfk7Dlgj1Lt8+lFZQgnroV+sPAMJK01UWeQ=; b=ijhzT5u/inJgKB
	KWqIZn4jBUhhPaUxoxKx4Xq9jtRBev1WLYvf/0/teuqcR3iz+jFFpMKLO3F2wRB9HhtumUYTkeQvB
	pvaD8I474fG3lVeL4UqjyXx5/Ttm15oXepEQDfZX5H+lBsg3clpvQcnzNp10UYYswXOk65ZGePXvB
	qF3a4FGjIuFLPsE5HNobqwmYKkAldr0vaz7U6V7qEzU1Jn4irLvbxBbsZ9KF6XIOSfGUo+ie9Uupp
	tNmXsmeH+4vuCMnzlIQTegXhsGV7ocDIHoIgxSogBSLmPKkF52YVKXX2K/LCcdawlT391d0A49U/P
	lfE35waV4sCRpGV+gNsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbl8W-0000000GbHV-0WcI;
	Thu, 10 Dec 2026 20:53:08 +0000
Received: from morty.yoxcu.de ([2a03:4000:4d:ce0:247a:4aff:fec8:b5a6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbl8T-0000000GbFk-0Lkh
	for ath10k@lists.infradead.org;
	Thu, 10 Dec 2026 20:53:06 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 88F5F1D87BB2;
	Thu, 10 Dec 2026 21:53:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1796935982; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=ug7s/ndgTfk7Dlgj1Lt8+lFZQgnroV+sPAMJK01UWeQ=;
	b=WYNLngIQjNSOAnwEhMWRkAWR6+1l4/g828P1zYUzVdOgjA8vLyVkHQakHNkw1g+4QXtHCw
	HYTTQQRMWwAau5GJzrSz7/4aDOJmgtlGrLYGQDJ1IKO+UBY2ufDxccOD2qABRQfQVuX3dj
	75U57YymIcxqsGtFPB3Z81+ijYttIYst9LkcSLZajN7MJN+35GwLRjOytwwqNyXIA/vxV9
	plLtD1Q6GQqEn5SDfP2SIafJ7NERZ48gsct5yQhiuVqwDvIOdhWj1pdbSKHz0Ho844HVwu
	kf9lH2+zorwbSOUsuvH4ctjppvgX8TiJlGChJG85ey3WnwTlLMOzlrWut8RsKg==
From: Michael Auer <mick@yoxcu.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Shunsuke Nagashima <shunsuke@nagashi.ma>,
	linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Michael Auer <mick@yoxcu.de>
Subject: [PATCH ath-next 1/2] wifi: ath10k: wmi-tlv: complete key installation on the WMI event
Date: Thu, 10 Dec 2026 21:52:50 +0100
Message-ID: <20261210205251.1753951-2-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210205251.1753951-1-mick@yoxcu.de>
References: <20261210205251.1753951-1-mick@yoxcu.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_125305_270845_6CACE3EB 
X-CRM114-Status: UNSURE (   8.60  )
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

ath10k_install_key() waits up to 3 s for install_key_done. Only the HTT
security indication completes it. WCN3990 (WMI-TLV) firmware answers a
key removal with WMI_TLV_VDEV_INSTALL_KEY_COMPLETE_EVENTID but no HTT
security indication, so every station disconnect waits the full 3 s and
logs:

  ath10k_snoc: failed to install key for vdev 0 peer ...: -110
  wlan0: failed to remove key (0, ...) from hardware (-110)

although the firmware event arrived 1.6 ms after the command (seen with
debug_mask WMI on a OnePlus 6, firmware WLAN.HL.2.0). The event handler
only logged it.

Complete install_key_done from the WMI-TLV event as well. The HTT
indication still completes it for firmware that sends one. A second
complete() for the same key is harmless because ath10k_install_key()
reinitialises the completion before each command.

Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1

Signed-off-by: Michael Auer <mick@yoxcu.de>
---
 drivers/net/wireless/ath/ath10k/wmi-tlv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath10k/wmi-tlv.c b/drivers/net/wireless/ath/ath10k/wmi-tlv.c
index 01f2d1fa9d7d..36234299d116 100644
--- a/drivers/net/wireless/ath/ath10k/wmi-tlv.c
+++ b/drivers/net/wireless/ath/ath10k/wmi-tlv.c
@@ -756,6 +756,7 @@ static void ath10k_wmi_tlv_op_rx(struct ath10k *ar, struct sk_buff *skb)
 		break;
 	case WMI_TLV_VDEV_INSTALL_KEY_COMPLETE_EVENTID:
 		ath10k_wmi_event_vdev_install_key_complete(ar, skb);
+		complete(&ar->install_key_done);
 		break;
 	case WMI_TLV_SERVICE_READY_EVENTID:
 		ath10k_wmi_event_service_ready(ar, skb);
-- 
2.43.0


