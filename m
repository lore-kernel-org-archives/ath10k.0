Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84F7606A336
	for <ath10k@archiver.kernel.org>; Sun, 29 Nov 2026 09:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CDSDzRdC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWOV45gb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Bra6GOzUHxPEiFoPSuvH32c+taQNHpWwv3qGC2h6ODo=; b=CDSDzRdCx9q63M8wOnIP3ZLCxL
	p0F6TLb/5bOXZDz7M+wS/zxNwh6pmkfWgLCFaoPMyw4hew4hb3ynuV0/f+E5xl7VxyLT8OJ6uXuGi
	7tkZHDdw45JQOQFxrIZoEcZh7X1uRZ+Nb/echue51Jfk/wgMhL5N3IzuiU7QDp55jK8TsDxDTgb9B
	ucxkKsdBvXLYvV9/srUdg9l2PYBgh2NzafZAhtmtc8XLzy2SIcOmb5BqreWKoBqt55poSLKiU3Mk5
	sF3WL2Y4Nyg1qFfk/xTz90ju8Xr+8hWK0TtWvgKMV3MtQEdQBRlgLvLawvGrfoaGnoKV8Bf+LJ7aK
	t753QWlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXap2-00000001iJU-1fxE;
	Sun, 29 Nov 2026 09:03:48 +0000
Received: from mail-qv1-xf35.google.com ([2607:f8b0:4864:20::f35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXaoz-00000001iJB-1BB8
	for ath10k@lists.infradead.org;
	Sun, 29 Nov 2026 09:03:46 +0000
Received: by mail-qv1-xf35.google.com with SMTP id 6a1803df08f44-91f0274f88cso127528876d6.0
        for <ath10k@lists.infradead.org>; Sun, 29 Nov 2026 01:03:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943023; cv=none;
        d=google.com; s=arc-20260327;
        b=Ag9p2chWBf5JTUQDju/m6rAeAEptAayoDsVc9tdXDgSlRBl8E7pWRaZex42gGx/2Ad
         oXouNDza8It24H3UMxArq/rhpUyzfZnsVEJ2qtK8YTEoXIQjGhYVQV8VvLsKG26uz1hA
         EZftaWFg41B151+S1DhrGiHtR9aNV7hpK2hCVbzvPYNH626EF8Fs49/0ZDxARtstWYjN
         2KGT0VIEQcUnS+TxBBOJrAUnXKwQ2AoPfV7ImAQFEqHeEIT0D3MxdjghHVw9hMWTyk7E
         U5uteEK36KdjM+TPXPDl1DydJ5ABlONhx7cY4pSH1AW0VVGJVneB/ReyS1lsEnG9QUhg
         G3fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Bra6GOzUHxPEiFoPSuvH32c+taQNHpWwv3qGC2h6ODo=;
        fh=257NU1k7yWpMtvADl0QXIxasDlKNfhRrsESSisMuHik=;
        b=nKSHrjlpy6xsLzge2b++J8V7OBW09cr6ocOQeXm8w3ve7WL0V5qjnej2rziuWWR8D8
         J4Uno3fEQjxyQzMpd/xgzkMC+VyDKSoz4nrlgjuWdN1d59cUBe2mULciTxfc/BfnfStz
         RVskV3+niV/45typvERT3Jl6agNJlT225vWZeT7KRMOxPj5MN4Bh4H6fsRM9DjmzwT+q
         S46ZX0H+eOOW9iopmaqa70XQlvqyGUBLxW+r5Cb5YGOXW/tsw0G5Cdng7L90TZIwgji6
         9NKQYGrB1U3qgVodE1wahBUvuQZOHiwdwOTsRyqf5kMq6XCKVXgxEJU5rDf8etoaT/aT
         vqNA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795943023; x=1796547823; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bra6GOzUHxPEiFoPSuvH32c+taQNHpWwv3qGC2h6ODo=;
        b=OWOV45gbXd6GJEcVBGu0wpnjW/WhdOtVA7GKyaz95Q1k5GqBBWyKLJndA4m1qqrN9Q
         Tg11MgDn354yAcoNB+lZhZpqWCBbEIS1s2ANmunquJRpuUQ7v2dZDdMhfClIMMIh83So
         fxNomw/Y308Xinay2WwEpdWIjRerG8UgBmpfOwk/Sq+mNWBgtX15dZY3bsCtkdMOZgHt
         O6GwxmjofchhifbhtIlPqfQDz2xtP61CYK0gPMMNFX+nFoE4Oc5YEMUWW6AZS70ByFq8
         LrXB7CLDs4rbODsddcq7I8PYNgIEbiNGydS0Z9oHNrQ7KXiT/vQP7OARDTxpwrC82o/H
         CDuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943023; x=1796547823;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Bra6GOzUHxPEiFoPSuvH32c+taQNHpWwv3qGC2h6ODo=;
        b=PBzuaJBafk3YTpN5kjAPgcCRcq3eOagAgI77gJjXsyn7N62AIaOGb1QTgcpeQ0s3E9
         38GTzqkFmOP+4pmoTMzRKOz6+LSGfD9OECrGl7JnTVG91BaeGQtZ8sSwDmPc0nYrLqWi
         lSm46w9sYJH9ZmcR7SpC4fNpg3oA2o0trxNohFIEh6mB4YvoEDtIIokkS6/WwJXUffQl
         svqI+jZ0M5dOFuK/ZkFrjpqQ5tBiYmQnB4GhQiYm1ox7N+Z0k2kCVwhLBG/eCHk0a3/+
         WPqAL6WoLx9quIcACo5cx9lVpLhOGT8BXqL2AXuLtGxe7n6Ca3YCZmA7cHdsULO7NzZT
         fRbw==
X-Gm-Message-State: APuU4Z+E97kTcGoa1lVsb9/mkGItn89N2oUVw6BEY/q7IC48mMF3NfeB
	VOXi9vz0kg5MU+rPoH6fHjx2QFVF3nSLrK4HAIHI/D8B0iBE7z5oueI70eM0JWg9UIr/7NCtAnH
	SphkAOmKOPC2dJgOzyoNxN/fR0cKCGywg98FS
X-Gm-Gg: AZFdTZfgD+N6F752t0z8G0hbhyFHcU9t9XV5DLOLu9L+5HuOL8vJp5BX3TpbiMQiI4G
	KUPAqEaJXNaRV9ONtdV4ZIIALcUoLH6h9XRbWAotO/Dl2zCpPHAvm4I5lybqvkbKluLOFCYtWYN
	BMMM0pXQATUWXw/qrm+rkgpsjAroJSoeqdoZBw22H2dw4SnWGJgRmPQmLNa9RwdqDtgxjNg+YlC
	d1cK3nEhg0MyqsbepqKaKwwwzHaV1GxOnUEOIwcaTH/ShHir7gEqZdMgoD/SbDjLqwrnNnqqvCv
	nfybEJOUmcf9f7i5GoK/nH0AuBl0n87H9tYgiudNTb87fmKuoR7zuXUNTfM4GFlQyW6WZvbt6Nx
	RGL0Dmhi0R+S/AwOoMs2HWNTBg6NIifaAJqsx9Q==
X-Received: by 2002:a05:6214:4f01:b0:91e:9b7a:7f12 with SMTP id
 6a1803df08f44-92134abd48fmr428282056d6.9.1795943023304; Sun, 29 Nov 2026
 01:03:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Morgan Wong <pbodq2@gmail.com>
Date: Sun, 29 Nov 2026 17:03:31 +0800
X-Gm-Features: Aa3M54oHc7GfH92LJRkxh7ihbhQra9FVqIVPEgwgzO7cZkYSd5a_7LskNG59wSU
Message-ID: <CABzKGg0_8QNsRUSPVuqygQVqqHxgXwZjKAbXj8nc1FCBV0=MPg@mail.gmail.com>
Subject: [PATCH 1/1] wifi: ath10k: fix missing unlocks of htt stats buffer
 synchronization handler
To: ath10k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_010345_350580_66993F13 
X-CRM114-Status: UNSURE (   8.03  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unbalanced unlocks or repeated locks in the normal path cause kernel
stall in the long run.

Tested-on: Linksys WHW03 v2 with both radios,
IPQ4019 (qca4019 hw1.0 with firmware ver 10.4-3.6-00140)
QCA9886 (qca9888 hw2.0 with firmware ver 10.4-3.9.0.2-00157)
on Openwrt 25.12.6 (kernel 6.18.60 with built-in mac80211 7.2RC backports)

Fixes: cec17c382140 ("ath10k: add per peer htt tx stats support for 10.4")
Link: https://lore.kernel.org/all/1475852332-18217-2-git-send-email-akolli@qti.qualcomm.com
Signed-off-by: Morgan Wong <pbodq2@gmail.com>
---
 drivers/net/wireless/ath/ath10k/htt_rx.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath10k/htt_rx.c
b/drivers/net/wireless/ath/ath10k/htt_rx.c
index ab2d373b4750..59b575dd5776 100644
--- a/drivers/net/wireless/ath/ath10k/htt_rx.c
+++ b/drivers/net/wireless/ath/ath10k/htt_rx.c
@@ -3942,7 +3942,7 @@ static void ath10k_htt_fetch_peer_stats(struct ath10k *ar,
  spin_lock_bh(&ar->data_lock);
  peer = ath10k_peer_find_by_id(ar, peer_id);
  if (!peer || !peer->sta) {
- ath10k_warn(ar, "Invalid peer id %d peer stats buffer\n",
+ ath10k_warn(ar, "Invalid peer id %d in peer stats buffer\n",
     peer_id);
  goto out;
  }
@@ -3965,6 +3965,11 @@ static void ath10k_htt_fetch_peer_stats(struct
ath10k *ar,

  ath10k_update_per_peer_tx_stats(ar, sta, p_tx_stats);
  }
+
+ spin_unlock_bh(&ar->data_lock);
+ rcu_read_unlock();
+
+ return;

 out:
  spin_unlock_bh(&ar->data_lock);
@@ -4017,6 +4022,7 @@ static void ath10k_fetch_10_2_tx_stats(struct
ath10k *ar, u8 *data)

  ath10k_update_per_peer_tx_stats(ar, sta, p_tx_stats);
  }
+
  spin_unlock_bh(&ar->data_lock);
  rcu_read_unlock();

-- 
2.56.1

