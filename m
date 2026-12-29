Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5793D606A31F
	for <ath10k@archiver.kernel.org>; Tue, 29 Dec 2026 18:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4/UmzY23;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPD6TzBN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=b5tznfc/0aNBoEDOBeA+STTSOnhbMAk6clq6YjzbENk=; b=4/UmzY230wxaBJohU0UJ8sfjPP
	zNsd1xooWmvxWfBrf+kcuA//q7D3++EihA1L7tBNe/G9T3dbaGhsUO1HkDzQFmWdfYPhwVQPCapZF
	T3a37eOyynhZGN/Rt8ud7XzINoMRv3lIOaYb0tHoOLV1bPIjc8uIotMvkfojj5Fy0EVgNJcGBgAKQ
	slv2BUJzreUAFbUc9vYejP6C80EcdbIruGT+RDE7SCBdpNU8Ok/oaciD/ax9PyrQefeVg6rLcdy+5
	s55KPP5RqHGksL+cmpnZ0WbiwHl6Zq/GhsNF1RVQ+2Vb0SDw32egRh87ORhXAF6qYq3UQKjAgdsF2
	vx9c+nEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xicP4-00000004Rvt-0SUC;
	Tue, 29 Dec 2026 18:58:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xicP3-00000004Rvk-0I4P
	for ath10k@lists.infradead.org;
	Tue, 29 Dec 2026 18:58:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 787704088A;
	Tue, 29 Dec 2026 18:58:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798570712;
	b=Khp9+wFEiRA0VbitdRt27RB5YgbxhABoav0tG0yg47UcSxb+xYTJ6bQ7Gov8HDPuHLPE
	 9H1KPQY09vu5fPk5JbTbcmtN/XbNHrkvesu4eAAa+bpwAeb/xa8LsV4QXo3CS3A3xMJ8j
	 lkUnGHu+of644fkc26rczZXb9ecsZab7xSzXNVLpQpfeDXaQ3wR9gnLWSmGS5P0drn/RB
	 iqeUBljXTjX18t7K6/S7uWemv02/nijStwFOvrhMY7qYCZ8eP1XI6+Z03IWPuF07fqDAr
	 FBZl97A+2DiGx8VOKbuJcR9JHUTbJGVngJmY90niSRY8bUFuFNScuAbfK7vwD+iu6mw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798570712;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b5tznfc/0aNBoEDOBeA+STTSOnhbMAk6clq6YjzbENk=;
	b=PDNmSdyh4vroJkoHz8z1EbZxNp0vG8+Y3681qWoMSKxtF2ztnkTarKMimnLoBLcp8tjH
	 aFvgKCuyC0pbr6FMxWO8EtyHdQ+Rwamac/Wu/5g8T9a8X11cfnNH8MDJCqZ8nysIOKDJb
	 BAdd2xP6zOALJ/82IrQXwjhU37EH7NfvHkfQZb+ECk0XAq/W1EUaw5SM0GAOe54T9iF5m
	 1livpTr5jgGAOzdLypuwNKJJ+5pUsIRiLSXdcw2vlJ2epwnMyEGf+QxbHGa+bqchHtBcD
	 OcbuHzEOqsmBwGhb6Ot2Kwx1O7KrccmQE/cfpLSzr0cg3f6XkHBvorsSSdyfTQp/FEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E55701F000DA;
	Tue, 29 Dec 2026 18:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798570712;
	bh=b5tznfc/0aNBoEDOBeA+STTSOnhbMAk6clq6YjzbENk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nPD6TzBNCaeb7Nb60HYahRVI/mOX9//yJ+O69dx/M05RbKDPdlsghvysAesSlp/93
	 slat3jOI8R9BHc7cfBYqkwJRNpFhI0blrjk3Ruvgmm1L7x4F/YcETTauje7nss2w4P
	 BLFeFfyG1+KlbRrfbDgRlg+2yq7Ihppsbi8Axy0goYgQtIaS3XTdX/AqwL1EfjWkyL
	 WT31H0IUYjuExzXdWj9Ds/KJXm2+Kpl9ZOaNfia/rcLwZKsw3vtMfjShVw/54mSEfq
	 F03vkP7m6+O/pmq+7DMBXNObmKUFWGzNuNUGP2732SMec1ajRXf09KKBdS8mxRJDM4
	 doYsgYFSucbyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7332E58863;
	Tue, 29 Dec 2026 18:58:31 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Tue, 29 Dec 2026 12:58:32 -0600
Subject: [PATCH ath-current] wifi: ath10k: free pkt_addr when idr_alloc()
 fails in mgmt tx
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-kbug-l3403-v1-1-2260fdd2b61c@illinois.edu>
X-B4-Tracking: v=1; b=H4sIANcCNGsC/yWM0Q6CMAwAf4X02SajCEF/xfhQZoGqmabbjAnh3
 53weLncLRDFVCKcqwVMPhr1FQrUhwr8zGES1FthIEddTdTjY8gTPpuja/DkPLckTGPHUIK3yaj
 fbXYBTjP6bCYhwXWXMQ938em/g3X9AenS6vx7AAAA
X-Change-ID: 20261228-kbug-l3403-90ca52ea2f6a
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798570711; l=1474;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=liKoiU2s6XF/Hk/UhI9G2VvdGN4Ku7fLbGrmoh2d9rQ=;
 b=haxq6X79V6jz3EE3dWX+sR4ZHUXlgWtx7FENV6V8oXOwyWqT8t1o6XFHGXG1GLqv7nWszUvTy
 HCMF+YuqQbDDXmC9by1JQISS5jiDCxxger/Ru9+tUVC4YLCkBw3cRgX
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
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
Reply-To: weidongw@illinois.edu
Sender: "ath10k" <ath10k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Weidong Wang <weidongw@illinois.edu>

If idr_alloc() fails in ath10k_wmi_mgmt_tx_alloc_msdu_id(), the error
is returned but pkt_addr is neither stored nor freed, so it is leaked.
Free it on that path.

Found by a static analysis tool.

Fixes: dc405152bb64 ("ath10k: handle mgmt tx completion event")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code),
then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/wireless/ath/ath10k/wmi-tlv.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/wireless/ath/ath10k/wmi-tlv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/ath/ath10k/wmi-tlv.c b/drivers/net/wireless/ath/ath10k/wmi-tlv.c
index 01f2d1fa9d7d..72703ae4a574 100644
--- a/drivers/net/wireless/ath/ath10k/wmi-tlv.c
+++ b/drivers/net/wireless/ath/ath10k/wmi-tlv.c
@@ -3078,6 +3078,8 @@ ath10k_wmi_mgmt_tx_alloc_msdu_id(struct ath10k *ar, struct sk_buff *skb,
 	ret = idr_alloc(&wmi->mgmt_pending_tx, pkt_addr, 0,
 			wmi->mgmt_max_num_pending_tx, GFP_ATOMIC);
 	spin_unlock_bh(&ar->data_lock);
+	if (ret < 0)
+		kfree(pkt_addr);
 
 	ath10k_dbg(ar, ATH10K_DBG_WMI, "wmi mgmt tx alloc msdu_id ret %d\n", ret);
 	return ret;

---
base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
change-id: 20261228-kbug-l3403-90ca52ea2f6a

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>



