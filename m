Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31EF606A31D
	for <ath10k@archiver.kernel.org>; Tue,  8 Dec 2026 18:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NJQqXyQe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xjjMlSFL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aflKumyiNQcwNRlcGjKQin7JpjUOkUT/08B4zejMK04=; b=NJQqXyQeQDM8RHDEHS+99GcICz
	6mcAfqPmuwKiW4JV/Xwt9yu+NrCm4EJdC/e6Lcbg9p8NFSCcizdzk2WKjDSu7Hs55KQ8hWuqxBJXa
	zDJ7d2xRAaiT0bjXhFJCDEHe9QsaH4RtSYd/Cs/yF/7izTYuQ+Kpsl9fauWOmg5DeubKZvt8Ahnl5
	xe0CajGIxlCp8uPHEZiVmhEFhAU8WL2Shz2wS6ovRKJHY4qYyjPYgmrW7oAP88g3GNvAz92fnhnKw
	nJ/lLsnRpivgDvE2tO2WffGJfPWlrpP0HIKvPu38I+u854PdN8g+R5bfB7WKhZdpO5PUgOjv/SvK7
	+BKIxZcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazkq-00000009xA0-25Zs;
	Tue, 08 Dec 2026 18:17:32 +0000
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazko-00000009x9V-15iD
	for ath10k@lists.infradead.org;
	Tue, 08 Dec 2026 18:17:31 +0000
Received: by mail-lj1-x22e.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso9012131fa.2
        for <ath10k@lists.infradead.org>; Tue, 08 Dec 2026 10:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753848; x=1797358648; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aflKumyiNQcwNRlcGjKQin7JpjUOkUT/08B4zejMK04=;
        b=xjjMlSFL5WwlvPj6oE1foesZzVG0r9Fnal/KMvht+Wft2gRY5nV1VJMElpuYu6Ozch
         bcB6zoSLkl2FwdWa7ZYclvsG81CqCnPtZWR8LJzau5NA+km1dABKIpZiOy+eXFgcYDBi
         a63ZoqYPNb6EKUw8cQWg2NGYlV7Q52INrZWhemp/o6DOvdt6WRee+Eq0/QzQjIQTBi/q
         JF451jZs7wdCo+h8IjNJ+C+I4GqVWEyl5D562rarJtsUsMNIvCVWBMunxcr19f/kk/yv
         +DHdB1/fqEgwi/zvTTym9/P+U1TkgLfWGScx/sOAJGXUXFWUCNrwlPAyTTP5aPrKSDR5
         Rc6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753848; x=1797358648;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aflKumyiNQcwNRlcGjKQin7JpjUOkUT/08B4zejMK04=;
        b=XjLBV3NZvrq/nq9/YUfNHsawhVINacNrfsDPIj/4IK1Lj269D+pKWlBkVUhtP53xxm
         2e45GxWqlnJLcSzET+KcQNWnOTi3yZF46b9g9obz+flmJ2ewqU6XVUgJDfJ32GtNZBWX
         RFswuIcFNQRkG+McIUof9ic/EZYvlfvXcYA3amm9Of+ac6T1Bri8Yua/b4q7e09rtT0Y
         /Y4gLYqt+tHoS2agL2n1Xn3vejTDFLkNHoPcBqeeokgCUKB0HPtOJOk3p6RSMWixV/7f
         S9NBCpEDgUl95xzq2E5Hmw6Z4s9XipbvuieacpAkqjwOM/vFMUP1qOBHrvEXaa7haRWY
         G1rw==
X-Forwarded-Encrypted: i=1; AL+hErFlcucsZ/DZ/pLyWNe6V8mXpXjlRQfQvi98WZ7lTML1yhCOVekx0l+PKzhCvyyJSpNLPCAPsJ4=@lists.infradead.org
X-Gm-Message-State: AB4q+uEaknVrKSmNDzwlcjbAY8r6QmmPSwghK8ph1ziIhfL6oVgNVGjU
	nzysrKgjOrhS2mCRkSdN4gTZ3avwgnVKDyLSAP1bysdKHP5DBEo84h1BOYA/tkR5
X-Gm-Gg: AZFdTZfa/STIvbtm5bk4oq1lyIUVX+97QDIkhafKsAOP7DDpRSFFBRubiC2ZO3lE7q/
	jKngb57WshMy753RROZwuQlweA2Q5COHBbh7ZeVeBO63CJGtOyt/IUrfuydUIWgqoMCVCom/hMT
	OUhRAWpyjGHJRP776hPL4eAj8exS3pX0+EOl14Lh4iPIEG7uKjlMNo33J5SOBHS99b095iirnrP
	LMNoIZNVryLyyK6+yQsfIIKIioimAksjkaPwoVa3Mh5AGNEafEys3P9B76md/4SoD1dDW/68rMa
	yGnS/Fx3FYTIBGvBoVcPplfEQIhlfNnqzSOAe27D7tmR2KCmFe4pq+HnNd2MPXhrLhcunk2yOCi
	ysH+rbjxlnF9m8LIjjrJANqbV9LYObDmstfl3CNDNsCmrK/2MxVFjBkCbOwh6Gefplj9mKFBQ2n
	pJ85pX8ra4fBGMMgzuxKd2BhzN6d/yGv328xEiQ/XldzGLg9q74cxOqPa7CwwGou3NpA9rNU5Dl
	o8CuhIpLJt2eYxgthH6FAdLxV0YMk43GeXZf2GaVFfJEvcJVu51TDiVth5KFw3sOeeLGc7ZDhpk
	DJvChIxZYpWFmEz0A5FW6fNZ97Om/t4NQGTmNXDhsAjN6Fiv9dk=
X-Received: by 2002:ac2:4bc9:0:b0:5c3:7ead:ed44 with SMTP id 2adb3069b0e04-5c3b4bc58bcmr42083e87.42.1796753847563;
        Tue, 08 Dec 2026 10:17:27 -0800 (PST)
Received: from tach01.nordicsemi.no ([2401:4900:1cb1:854b:e39e:e734:26a6:954b])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b461954dsm72793e87.66.2026.12.08.10.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:17:27 -0800 (PST)
From: Chaitanya Tata <chaitanya.mgit@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH ath-next] wifi: ath10k: disconnect stations on every firmware restart
Date: Tue,  8 Dec 2026 23:47:17 +0530
Message-ID: <20261208181717.710199-1-chaitanya.mgit@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_101730_382599_748287FC 
X-CRM114-Status: GOOD (  14.43  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chaitanya Tata <chaitanya@dotstarsystems.com>

The firmware assigns the 802.11 sequence numbers of the data frames a
station sends and, outside raw mode, their CCMP/GCMP packet numbers.
Both start over when the firmware restarts, but the AP still has the
old values. Its block-ack reorder window drops the frames as out of
date and its replay check drops them as replays, so the station looks
connected while no data gets through until it reconnects or the
pairwise key is rekeyed.

Commit 2c3fc50591ff ("ath10k: Trigger sta disconnect on hardware
restart") works around this by disconnecting station vdevs after a
restart, but only on hardware with hw_restart_disconnect set: WCN3990,
and since commit 13781efe819f ("ath10: set 'hw_restart_disconnect' for
qca6174 hw3.2") QCA6174 hw3.2. Nothing about the problem is specific
to those chips, and the PN reset has been confirmed as the cause in the
discussion of the latter.

Disconnect station vdevs after every successful restart and remove the
hw_params flag. Other vdev types, AP included, are not affected.

Suggested-by: Linus Torvalds <torvalds@linux-foundation.org>
Link: https://lore.kernel.org/all/gmail-patch-mxdgikns.j83zarqvktvr@linux-foundation.org/
Signed-off-by: Chaitanya Tata <chaitanya@dotstarsystems.com>
---
Compile-tested only (x86_64, W=1); I don't have ath10k hardware. The
behaviour on WCN3990 and QCA6174 hw3.2 is unchanged. The problem and
the AP side (mac80211 reorder window, replay check, block-ack
renegotiation) are reproduced on mac80211_hwsim here:
https://github.com/dotstar-systems/wifi-fw-restart-repro

Based on ath-next, which doesn't have 13781efe819f yet. With it, the
QCA6174 hw3.2 hunk in core.c removes "= true" instead of "= false".

 drivers/net/wireless/ath/ath10k/core.c | 17 -----------------
 drivers/net/wireless/ath/ath10k/hw.h   |  2 --
 drivers/net/wireless/ath/ath10k/mac.c  | 13 ++++++++-----
 3 files changed, 8 insertions(+), 24 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index 2010790459a3..2a7ca7109c8b 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -100,7 +100,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = true,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -141,7 +140,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = true,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -183,7 +181,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -220,7 +217,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.bmi_large_size_download = true,
 		.supports_peer_stats_info = true,
 		.dynamic_sar_support = true,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -261,7 +257,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -302,7 +297,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -343,7 +337,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -388,7 +381,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.tx_stats_over_pktlog = false,
 		.supports_peer_stats_info = true,
 		.dynamic_sar_support = true,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = true,
@@ -435,7 +427,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -488,7 +479,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -539,7 +529,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -580,7 +569,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -623,7 +611,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -665,7 +652,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -699,7 +685,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.uart_pin_workaround = true,
 		.credit_size_workaround = true,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -747,7 +732,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = false,
-		.hw_restart_disconnect = false,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = false,
@@ -784,7 +768,6 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.credit_size_workaround = false,
 		.tx_stats_over_pktlog = false,
 		.dynamic_sar_support = true,
-		.hw_restart_disconnect = true,
 		.use_fw_tx_credits = false,
 		.delay_unmap_buffer = true,
 		.mcast_frame_registration = false,
diff --git a/drivers/net/wireless/ath/ath10k/hw.h b/drivers/net/wireless/ath/ath10k/hw.h
index cd468b24bd33..91adb8bcdfa5 100644
--- a/drivers/net/wireless/ath/ath10k/hw.h
+++ b/drivers/net/wireless/ath/ath10k/hw.h
@@ -630,8 +630,6 @@ struct ath10k_hw_params {
 
 	bool dynamic_sar_support;
 
-	bool hw_restart_disconnect;
-
 	bool use_fw_tx_credits;
 
 	bool delay_unmap_buffer;
diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index 249d12216983..9501aa15fcea 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -8173,11 +8173,14 @@ static void ath10k_reconfig_complete(struct ieee80211_hw *hw,
 		atomic_set(&ar->fail_cont_count, 0);
 		atomic_set(&ar->pending_recovery, 0);
 
-		if (ar->hw_params.hw_restart_disconnect) {
-			list_for_each_entry(arvif, &ar->arvifs, list) {
-				if (arvif->is_up && arvif->vdev_type == WMI_VDEV_TYPE_STA)
-					ieee80211_hw_restart_disconnect(arvif->vif);
-				}
+		/* The firmware sets the sequence numbers and, outside raw
+		 * mode, the PN of the data frames it sends, and both start
+		 * over when it restarts. The AP then drops those frames as
+		 * old or replayed, so make every connected station reconnect.
+		 */
+		list_for_each_entry(arvif, &ar->arvifs, list) {
+			if (arvif->is_up && arvif->vdev_type == WMI_VDEV_TYPE_STA)
+				ieee80211_hw_restart_disconnect(arvif->vif);
 		}
 	}
 
-- 
2.43.0


