Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4345606A681
	for <ath10k@archiver.kernel.org>; Wed,  9 Dec 2026 11:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gFgyr23u;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hp2iPRTW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nnlyy2kdPj3dqlowx/ZW04Th8h0Xra2lJTwVIGx1/IY=; b=gFgyr23uAfzTwGnISePqCzS5Z+
	3upl0damZYA1OzX0+7hyotKDWRJrYFC9NKBtrKe3xqIZqq9rbobkMEWEahuv0UetBt9q7go2hIkjC
	Z9HNeJtINggItMlnbqv0hdAJcL5fDGVRTDSs97QU27G85xY4O8pK2Iib6So8OpQIfuikDYjv92JeN
	10fI+VLZb3wSoQwE3sUHKuAGkk/mwczRnXL6+6EimZGc41ojbJzYk/FuOu1HAwEybv7RyoUFG9UKR
	ucYPBCferk9uZMJHHADlzWVIF4J8kEzsT/nYPx21v5xcm3mdTc0VRhHfg7ZPdwxb7EhfAhViBKATz
	cJFNussw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFwF-0000000BrmO-34hl;
	Wed, 09 Dec 2026 11:34:23 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFwD-0000000BrlO-4BJP
	for ath10k@lists.infradead.org;
	Wed, 09 Dec 2026 11:34:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 718E461DEF;
	Wed,  9 Dec 2026 11:34:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816061;
	b=KBlRuMrJ+hCGIQPs0wRE4jeTLcURZ7Lb2lxgvwZLPuHxbxeFuEbCltuwMD15vtSbuYl3
	 jUVQ7+opem1AuoT7XSc+XVRPAhRdoChbAH6FV5AnPdWXSlYG3A8L7jgoveBzae1pF150D
	 dPzVUV33J/c4qg07mNa9peh9CXgjAM6Uh38O+OgpEZJK8UqTpYtIeL2LJyMMoDk0qMWtp
	 P2w5S7j+AcaoV3vVoqG+5HC3bx5jJLRGK+uJmLupERHw6WPNgcHBViTrDJqTFIfFuMy0B
	 9wqyboSEGiU9S3Hu0rHKnhBt7hsm02MzZsMfvbzd+UarN7sWf8yS7a5htGP/jFBtksQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816061;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nnlyy2kdPj3dqlowx/ZW04Th8h0Xra2lJTwVIGx1/IY=;
	b=qgQ8ke8E9H7ezeYpW9cwYceApUVEsrsZ+XXkGFo+TyI3UFLuBcY61ihQmwtR2sZOb44F
	 zom+1j7BDl82mKEW0NsFK6p40NfRsiw3FAwXqbF37//oYNZwO+fKnsGvPjQWyGg+a7dNZ
	 J4MRAo88Z8c3dj/RXkQjytPMXB3TfnU5kR0lvB9uoklwaeNzu94dhiS4FFq/n43Oc2VcI
	 cVYPNnU0fYtVNZLhP2Ju140zxoOm/A9yerhJmB2kJxOs8u3FfYaDNcaoVM5/grTQufaD4
	 Bvwlyv3bz4K/draTO6Kt4JuRmFloteZbRDsN4lu9BeZqPLy5km2TVHExPHcb4TdSV4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 80B3F1F00A06;
	Wed,  9 Dec 2026 11:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816061;
	bh=nnlyy2kdPj3dqlowx/ZW04Th8h0Xra2lJTwVIGx1/IY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hp2iPRTWQEU8s4/CXkI2NOPLgGrWkE5LHV0By+S7E6nE+YF0lhs/84FwAEHQeujW1
	 qVnGFkbKxxURVjkdzc8PqkFN4AMivTeKpJpJvMVd/FCPTaQmAZPezY+V65mPNlEQz1
	 EsymIZfMGwMluEkdbCfe9WwZFfDwZHZLJH1QDVuLUXNxAUi3DbtuQzQBGO86G1QquL
	 7kGEhZmQrcaSPTf8gAhjgcpIeJfBH+u82rRw8azR2xZZjU0ZhIpT9wWiz0s3oDmGFR
	 mIeGawYXvQoRRfn2i142DqtRWI4osSrTx9pZ07RNLb/zLyAkQc/tGXkoT1SrnAOHnb
	 /GHEKX4k47geQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 10F0651886;
	Wed,  9 Dec 2026 11:34:20 +0000 (UTC)
From: Shunsuke Nagashima via B4 Relay <devnull+shunsuke.nagashi.ma@kernel.org>
Date: Wed, 09 Dec 2026 20:34:05 +0900
Subject: [PATCH ath-next v2 1/2] wifi: ath10k: skip disassociation down for
 a station vdev that is not up
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-ath10k-series-v1-send-v2-1-d46cc978b62e@nagashi.ma>
References: <20261209-ath10k-series-v1-send-v2-0-d46cc978b62e@nagashi.ma>
In-Reply-To: <20261209-ath10k-series-v1-send-v2-0-d46cc978b62e@nagashi.ma>
To: Jeff Johnson <jjohnson@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org, 
 linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 James Prestwood <prestwoj@gmail.com>, Conn O'Griofa <connogriofa@gmail.com>, 
 Tawheed Makhdoomi <_@tawheed.cc>, Michael Auer <mick@yoxcu.de>, 
 Fabricio Akio <fabricioakio@gmail.com>, Orel Fichman <orelmz@gmail.com>, 
 Shunsuke Nagashima <shunsuke@nagashi.ma>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816058; l=4541;
 i=shunsuke@nagashi.ma; s=20260927; h=from:subject:message-id;
 bh=Lv5z//cJo5HQ6MgR6EpCjicOoEUz9XW7PSU5XaEpiSA=;
 b=GJLyT1jxKOA4W/dh2ar04eVn3rXMSaMdmm6ZDnh7lOmUIXMlcGL1/LtcTGV5CORe5zgburar1
 Gm0RcPlvfpKCldRjfTG8+0dyqSxz+FhBhjA1tskcQ6SpzWjIiYdKa8L
X-Developer-Key: i=shunsuke@nagashi.ma; a=ed25519;
 pk=5WP8Bzifiy3DFoCeQ1lLy2osPmlNAkq71Un7ly9lbpk=
X-Endpoint-Received: by B4 Relay for shunsuke@nagashi.ma/20260927 with
 auth_id=1069
X-Original-From: Shunsuke Nagashima <shunsuke@nagashi.ma>
Content-Transfer-Encoding: 7bit
X-BeenThere: ath10k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath10k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath10k/>
List-Post: <mailto:ath10k@lists.infradead.org>
List-Help: <mailto:ath10k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath10k>,
 <mailto:ath10k-request@lists.infradead.org?subject=subscribe>
Reply-To: shunsuke@nagashi.ma
Sender: "ath10k" <ath10k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shunsuke Nagashima <shunsuke@nagashi.ma>

ath10k_bss_disassoc() sends WMI_VDEV_DOWN whether or not the vdev was
brought up. When mac80211 replays the station state during
reconfiguration, it can call it for a station whose connection attempt
is still pending: the vdev is started but not up, and the AP peer
exists. On WCN3990 firmware WLAN.HL.2.0.c10-00459, a VDEV_DOWN while
the peer still exists makes the firmware assert.

Send VDEV_DOWN from ath10k_bss_disassoc() only when arvif->is_up is
true, and log when it is skipped. The next patch brings down a station
vdev that never came up after the stop in
ath10k_mac_op_unassign_vif_chanctx().

Normal disconnects are not changed. With this patch and the next one,
in a CONFIG_ATH10K_DEBUG build, no DOWN was skipped in 5 WPA3 cycles
(4 of them with an association rejection with status 30 first) and
5 WPA2 cycles, and each normal disconnect sent exactly one VDEV_DOWN
from ath10k_bss_disassoc(). The change is not specific to WCN3990, but
only WCN3990 was tested.

Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.2.0.c10-00459-QCAHLSWMTPLZ-1

Tested-by: Michael Auer <mick@yoxcu.de> # OnePlus 6 (WCN3990)
Signed-off-by: Shunsuke Nagashima <shunsuke@nagashi.ma>
---
Notes:

- This patch was run on the device only together with the next patch.
  The path it changes was run in a CONFIG_ATH10K_DEBUG build: a hardware
  restart through debugfs while an association was pending (waiting
  after a status 30 rejection). With only the next patch (the same code
  as in this series), the firmware asserted in the VDEV_DOWN from
  ath10k_bss_disassoc() 29 of 29 times. With this patch added, it did
  not assert (0 of 5), and the down was skipped each time. The debugfs
  restart path itself gives SMMU fault and IRQ warnings, with or without
  this patch.

- v2: rebased on ath-next after commit 0517d60096ee ("wifi: ath10k:
  reset TXBF before taking the vdev down on disassoc"), which moved the
  TXBF reset in front of the down. The lines this patch adds and
  removes did not change, only their context. For a vdev that is not
  up, the driver now sends the TXBF reset and no down: the same WMI
  commands as with v1, where the reset came after the skipped down.
  The device results above are from v1 on the test kernel below, which
  does not have 0517d60096ee. v2 was only build-tested.

- I tested only WCN3990 (hw1.0 SNOC, WLAN.HL.2.0.c10-00459). Michael
  Auer tested v1 of this patch and the next one on a OnePlus 6
  (WCN3990, WLAN.HL.2.0.c8-00050) with a 7.1-rc1 based kernel. TDLS,
  P2P client and multiple vifs were not tested.

- Test kernel: a v7.2-based kernel on a comma four (SDM845) that also
  carries three out-of-tree ath10k patches (MAC address, in-order rx
  A-MSDU, SET_KEY wait).

AI-assistance disclosure:

I worked on this with Claude (mainly claude-opus-5-5 and
claude-fable-5-1) and Codex (gpt-6-astra). They helped go through the
logs and sniffer captures, draft the code changes and the debug builds,
and write the English of the commit messages. I reviewed the code. All
device tests ran on my own comma four, and the results above come from
those runs. For v2, Claude (claude-opus-5-5) also did the rebase onto
ath-next and the build checks.
---
 drivers/net/wireless/ath/ath10k/mac.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index 249d12216983..c10587b1a377 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -3203,10 +3203,21 @@ static void ath10k_bss_disassoc(struct ieee80211_hw *hw,
 		ath10k_warn(ar, "failed to recalc txbf for vdev %i: %d\n",
 			    arvif->vdev_id, ret);
 
-	ret = ath10k_wmi_vdev_down(ar, arvif->vdev_id);
-	if (ret)
-		ath10k_warn(ar, "failed to down vdev %i: %d\n",
-			    arvif->vdev_id, ret);
+	/* During hw restart reconfiguration, mac80211 replays disassociation
+	 * for a station with a pending connection attempt. The vdev is started
+	 * but not up, and the AP peer exists. A down then asserts at least
+	 * WCN3990 firmware.
+	 */
+	if (arvif->is_up) {
+		ret = ath10k_wmi_vdev_down(ar, arvif->vdev_id);
+		if (ret)
+			ath10k_warn(ar, "failed to down vdev %i: %d\n",
+				    arvif->vdev_id, ret);
+	} else {
+		ath10k_dbg(ar, ATH10K_DBG_MAC,
+			   "mac vdev %i disassoc bssid %pM skip down (not up)\n",
+			   arvif->vdev_id, arvif->bssid);
+	}
 
 	arvif->def_wep_key_idx = -1;
 

-- 
Git-157)



