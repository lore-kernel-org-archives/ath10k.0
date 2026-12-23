Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39707606A691
	for <ath10k@archiver.kernel.org>; Wed, 23 Dec 2026 02:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ms2RsL91;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDTE06lH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GXjJWBY9wTunV3xOxxeLWIqekPzEHY+v7b0v5mje+fQ=; b=Ms2RsL91mnMYZtixt3oiMEoZlL
	xbjBtKplo/tdxMv9jKE/cM5sZSHIVpiL/LRuhYrfvwciDCnbv/RqQRLRydNFFifXH/gpZMY/j53CP
	rrdnel5X1hzXFpYnQn/jdX5+grlqHbsuO4Oxi9yT/35aHAM3ODvbUX2Ybo8tsvFHURGoy9OP7Qq9F
	v3cKzkK2bjiOnbUCoPddZHGig5n3ZYq82qItflMiO5WVxiU2HlYqoIyyS4dq+q2DfggZ7wx6NzG1x
	G9KX5ZwxMB+7IWYUatvHeEL6Cnq3r9FcocIIER9cZZPKeKnetmoythrScYILRGcqgUUNqgHzD9wD/
	5qDgXAPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgBoE-0000000Bwut-46MN;
	Wed, 23 Dec 2026 02:10:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgBoD-0000000Bwtz-2FAm
	for ath10k@lists.infradead.org;
	Wed, 23 Dec 2026 02:10:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE53A437B1;
	Wed, 23 Dec 2026 02:10:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797991828;
	b=fGO3KhDvEKlHMOyBaO4oKHySgm9LqEIOXn0QbHi12eWb+PAs7oaoOwL1F7tMPg8YD/oQ
	 zsIzZn+laGRlC84PaEgDFIIuFIdIN2sf5gj8dwNt/txiLQ/WC1/SIclUjBKrfOdWCQWi0
	 dx57rSZp8h05iibDA6EqPgFTRwRvG+45zn/vL/retg3Vf7hhvWhaG3z/6h0O8K+0ptFna
	 O/rOqkCkDMDMHZxB2Prk6XnoXtoeLLMX+1Pvu2EJG/SBtmDCb8gqTkpJAIrsR+2T1zjg1
	 hKwvMf24GsqTuKpZsMeZ5H1Um6hrP+MgRULVEI9+a/iP+AqPfCH6Db+JYn0hYnxNNhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797991828;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GXjJWBY9wTunV3xOxxeLWIqekPzEHY+v7b0v5mje+fQ=;
	b=Xx7ek/XtjVa3G4tG9QLqHlKXxNzY130lnkutD3yLMAbQwqFSKsAa25cOV3gyCGfnvrJW
	 piBKrKue6RwX9C29W2NEx5jTlBb3M8fxbS0bvvRZ/loXxNpDOIoY8A4VqQxt8SmDGa/ze
	 dY8FRaOlxn6nSuCsGlLWtORKK/d5AxNY5uM/1iGO9cBikMOsiVN5uWmVSkAZQDPRVbkH+
	 Uh/YUbvtEuEjM25Oxe7yqtIHvAaPuYMOGtv9av2Jt1A92rgPPbdC+aYJ+cw8YlnTGtl24
	 5TpuC+ffr70tiwhUDIlUQZaFDhCLtJ0naAOlaxL4YnW8xokU6AwQwoDNU8Kme81ZgFA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 374F01F000DA;
	Wed, 23 Dec 2026 02:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991828;
	bh=GXjJWBY9wTunV3xOxxeLWIqekPzEHY+v7b0v5mje+fQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=aDTE06lH/NnLHkUbalyCGoZQ7wOD+n32d8RsDA7fMaFtJdDPseCT7s7Xk2Qy140hR
	 yQj1SjhESgn3D6bbcaStIb+4xRtVsLGReJHFazeG0i2ST6n6uuJjTEqZCHSrwg00vs
	 S+1UU7LuS7iY6jyPdssvXIavXVNge/NTw30Ka6pooNFiGdWttBy58vNfN8ICbj/Qjg
	 3wMjTNY1G+Dc0Z6Uog0yl1U0PBvC7am8lTz/kg0inj4Wv90lKc/qsI2o8zOJsdqDVJ
	 Rjh4w0tL83AYssmV95wzrqN+/XvnvAR4rjgay9AegeWTCGc+/+02HLQfdPacy36ygl
	 BSMFXjDe3EXLA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BD11E56CCA;
	Wed, 23 Dec 2026 02:10:27 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 20:10:28 -0600
Subject: [PATCH ath-next v2] wifi: ath10k: don't arm the scan timeout for a
 scan that did not start
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-b4-ath10k-scan-timeout-v2-1-fd2b443d0d0a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAJMtK2sC/yWM0Q6CMAwAf4X02Sas4jT+iuFhjCLVOMxaDAnh3
 5n6eLncraCchRWu1QqZP6IypQJ0qCCOId0ZpS8MVJN35C7YNRhsdPUTNYaEJi+eZkN/jiGcaOj
 p6KHE78yDLL/xDUqAiReD9m907h4c7fuFbdsBAMboDIQAAAA=
X-Change-ID: 20261218-b4-ath10k-scan-timeout-67caa52fd236
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath10k@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797991827; l=2616;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=C933H77nUJfSnya/HLjJ4RAKdA/W0tS9Ms9HGB+CDeM=;
 b=z13zVsro7yxNBGS9Jg5SHXc0ImStK+UZSkIFjPgTJcK05shgT7vdt+ohlOb01ax4V37gogn6o
 qVhmHcBu5fMDdmBlF2loVH5nf5Cczx8NLsSOM1fl7mQbdQk2Km0CTSL
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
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
Reply-To: christophergriffin05@gmail.com
Sender: "ath10k" <ath10k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Griffin <christophergriffin05@gmail.com>

When ath10k_start_scan() fails, ath10k_hw_scan() sets the scan state
back to idle and returns the error to mac80211, but first still queues
ar->scan.timeout. The timeout then stays pending for the full scan time
(20 s by default) although no scan is running. A scan started within
that time gets no timeout of its own, as the work is already pending,
and the stale one aborts it early.

Don't queue the timeout when the scan did not start, as
ath10k_remain_on_channel() already does. Until commit 634349bae0b2
("ath10k: move hw_scan worker queuing") ath10k_start_scan() queued it,
on success only.

ath11k has the same code; there, a QCN9074 firmware crash during a scan
left such a timeout pending.

Fixes: 634349bae0b2 ("ath10k: move hw_scan worker queuing")
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
This was patch 3 of the series "wifi: ath10k/ath11k: firmware recovery
deadlock and stale scan timeouts", where Loic reviewed it. It is sent
again on its own so that it does not wait for the two ath11k patches of
that series, which stay as they were posted. The code is unchanged.

The stale timeout was seen on ath11k, which has the same code: on a
QCN9074 a firmware crash failed a scan start with -110, the timeout was
armed anyway and fired after the dead radio had been unbound. On
ath10k this is compile-tested only (x86_64, W=1, on ath-next).

The change and this message were written with Claude, an AI coding
assistant.

Changes in v2:
- Sent on its own instead of as patch 3 of 3. No code change.
- Picked up the Reviewed-by from Loic.
- Dropped the Assisted-by trailer; the note on AI use is above.
- Link to v1: https://lore.kernel.org/all/20261105-ath-recovery-scan-timeout-v1-3-99a70d89e114@gmail.com/
---
 drivers/net/wireless/ath/ath10k/mac.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index 9501aa15fceae..aa5346b9c8169 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -6489,6 +6489,7 @@ static int ath10k_hw_scan(struct ieee80211_hw *hw,
 		spin_lock_bh(&ar->data_lock);
 		ar->scan.state = ATH10K_SCAN_IDLE;
 		spin_unlock_bh(&ar->data_lock);
+		goto exit;
 	}
 
 	ieee80211_queue_delayed_work(ar->hw, &ar->scan.timeout,

---
base-commit: 6c17058df51333bde765894cdb421862187d8c9d
change-id: 20261218-b4-ath10k-scan-timeout-67caa52fd236

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>



