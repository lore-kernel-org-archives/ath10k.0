Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60698606A32C
	for <ath10k@archiver.kernel.org>; Thu,  3 Dec 2026 18:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KY/YLqL2;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Q6AvKZJ5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=luYY47IaAxiy9KgSLEE+bKDj3BYmQ74/1g16CAro0CM=; b=KY/YLqL2smoWYCDYWQgHaOWoJL
	UqMHVeXevFju/jPNgxN7IMLIlXPtdF/cxOGfQ3u/hFXXsTbJFb9xRhnVQ6RfvnjlUI7AWZLAszrCA
	x9CEWl9LNNych2kBa2MPNy1EGJwI8raaPwMUcUTgMS7FcIFGz1WXTR6yf194J3As16MkUKIMiiFjv
	R3HtHuh36wLbR1YYV16tic84R4qMZ63GeTm/C6wAFf2sKtS+1dK+NcWa+wjPPzFKHPcNH+rRKWDyY
	2p910t15mhpue6PbtQlgx8Rz8pFlIlAuYn/MApITg35ewh+ogKD3KyTzZ8coTVbO8RW+Cp+0Azaf4
	L5O96w4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBVL-0000000FZR1-35aa;
	Thu, 03 Dec 2026 18:26:03 +0000
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBVI-0000000FZQH-0FJM
	for ath10k@lists.infradead.org;
	Thu, 03 Dec 2026 18:26:02 +0000
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id C81733F802
	for <ath10k@lists.infradead.org>; Thu,  3 Dec 2026 18:25:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796322355;
	bh=luYY47IaAxiy9KgSLEE+bKDj3BYmQ74/1g16CAro0CM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=Q6AvKZJ5kFyex3IR9ls83tWw5NLtOfI9ZSkPuVmHp9v9t4aecGWNKZ5XKnJy1bwBW
	 oST0UEbdQc+/ag8vNyP7ENbOGRwDGz99uqybn8dE0dFNoxDPJsGWceM2DSlv4/GTq3
	 MF1deSc6RnEZ/sQ2h3y/jd+OevHsCAWNw7Yhy6SSHDD49x3z/JC4LWsnS38qTkSP1x
	 miShINuS9OxNPbGIdsQx82Vh0hLVNOKdhODFqf+hB76BUYUErrI34khpV+e7L5WKeo
	 KP7zl1RbfGNgwPJjjnp5oZTyJw2mFGDp4KjEjxmlDc1Tdi5+3Lx6/YJCjE/IWqOErz
	 N/gntZPIWcUie4h3aWDHIXw8yqHddOvhCYhaXyvmxpq1FVxellkvTcugIeW7IF51kB
	 VmlJwn+bJAyJ+31xHcKwrxvheQZ4NxSGVw/VzUzZhoIW5Y/3gvJRAGMxsuLAkHW+Sa
	 MnPj6D05cK069KQoxs7SUXdU3uAKyUvLbgncgWhlmPj2RRs26Jz0MVJKGcb5rj61RZ
	 Ow5R10vilNlJnr2cxJJB4XJeqaHV+KmPQsdvpO/rRshxePcB5nDwWgZv8haAWJnEKG
	 7KHfP9bDqbI2x1bjgDu8qNckVyymYI4f/RCKOXBXnWWYSkthA+EX51bgVdchtTebHz
	 HhyqAhFRLTwaKteFWD7F6ta4=
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a80bd45e1cso326625e9.3
        for <ath10k@lists.infradead.org>; Thu, 03 Dec 2026 10:25:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322355; x=1796927155;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=luYY47IaAxiy9KgSLEE+bKDj3BYmQ74/1g16CAro0CM=;
        b=p+KMKwqGwonKT2m7fWHygKX/vWWXWNBdlp4ZkEieQNADBo6cHL03DIz+HiS0pYUb9/
         I8m8ubMzUPKU1JrqQ8VJVQx7LyulaL4byY4qeRvl+jSHvcet9/mALW/tJxyiGMDgTUjZ
         tLHKjYEcfpgS255fCVsjZ32j9QuVqY2jBcP9OUl0ugTVBh48JKS5Nflvm746XJqftBro
         eZHEc6RRCGCRav0DWGjQsKrIDyjGSwho/2vK7cNAo31zAckyoQJ1WyTl5CxQ/OgP3WYu
         /f2Nm/4kN7jeHWKbQw0xkzWXC2oEZRWxtU5y6wE+qrVVNHCUDjIrR4J2U97DXg99JTed
         8Ifg==
X-Forwarded-Encrypted: i=1; AL+hErEC0Vg96Wk05Yx275ZlPc4D+XljgZsqzNKOrvNSKAPvdWLqSipm4LF+osDhaHNki9vSC/ClsVU=@lists.infradead.org
X-Gm-Message-State: APuU4Z/6wV3/Eq5jAKV+upXewnKGH1eSPIjX27YO78gNBDIbYVkJfP2s
	/2vzfo40y1LxTvRlg3sv/hERKxcCj7G3n60QyUpZ/7g4AhcRSSXYtaYJeLWv+giE1x2/gEvPVpV
	+JwiTmETT1q6eVfesbNTx8PR/gHUlwYLIj/p+owLUn6pL9B3ltYl3KKl5uCeof/sc0lNDUufgsL
	FaYIdyloBCM18=
X-Gm-Gg: AZFdTZcsM33FPqhhPOcqvS9/7sAb93sXuGjueFE91XFBqoNWXBjSI8H7PmTmnIgXr0t
	mhxJrKSQEEpTbMzWfDhi9O+1ctwD2yJ3QNECHaEtEYKrKMcNJZcO89kpfelDAczb4VoCLoUrowf
	vDibi8qy7dejHYhEefcjoyieSMbH7poeDDt4yAfcez0rTKs7xUnzCArJaBurI81XcCzhRsefG78
	7NtiubUAk7RacYKJERUvWsAw4fCbyEetGOyMfS+hxe4DNLi3cZl40K2KBp+k6tJp0Bx+BsPlHi1
	4JMTeyEIOegXDxYxrUEbpXuIWkNFlTgBFBC8nacpuSAb+X7IekP7zFnYJGaC1u+ofDQCIcMg3E1
	3Mabl+Uz0Uf7GLD4rD4z/YVXfHLvzIRVQB38qsv4iKh9CRWVT/EwBbnCbM6r+aR6E5DGBSPMUus
	/Ib/ik6CNZ9cSfqiffdrPxyI1esiJHuMqnSwEeOiECp3+lC+mOqv46WoUf9ajrTt0pmQBC/QnZt
	f95GzQ=
X-Received: by 2002:a05:600c:4e0d:b0:4ab:e27d:e241 with SMTP id 5b1f17b1804b1-4bb88922c6amr804669735e9.15.1796322355379;
        Thu, 03 Dec 2026 10:25:55 -0800 (PST)
X-Received: by 2002:a05:600c:4e0d:b0:4ab:e27d:e241 with SMTP id 5b1f17b1804b1-4bb88922c6amr804669465e9.15.1796322354984;
        Thu, 03 Dec 2026 10:25:54 -0800 (PST)
Received: from t-14.home (2a01cb0008832300875c230b1888f250.ipv6.abo.wanadoo.fr. [2a01:cb00:883:2300:875c:230b:1888:f250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm83046005e9.15.2026.12.03.10.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:25:54 -0800 (PST)
From: Fabrice Derepas <fabrice.derepas@canonical.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Fabrice Derepas <fabrice.derepas@canonical.com>,
	linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	"Claude Opus5.5 (Frama-C)" <noreply@anthropic.com>
Subject: [PATCH ath-current] wifi: ath10k: fix out-of-bounds write in offloaded rx frame alignment
Date: Thu,  3 Dec 2026 19:25:40 +0100
Message-ID: <20261203182543.1103174-1-fabrice.derepas@canonical.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_102600_504387_9935CB49 
X-CRM114-Status: GOOD (  16.70  )
X-Spam-Score: -4.6 (----)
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath10k_htt_rx_h_rx_offload() validates that the offloaded MSDU fits the
skb tailroom with

	if (skb_tailroom(msdu) < __le16_to_cpu(rx->msdu_len))

then appends the payload with skb_put(msdu, msdu_len) and realigns it:

	offset = 4 - ((unsigned long)msdu->data & 3);	/* 1..4 */
	skb_put(msdu, offset);
	memmove(msdu->data + offset, msdu->data, msdu->len);
	skb_pull(msdu, offset);

The check accounts for neither the alignment skb_put() nor the memmove().
Two things go wrong, at adjacent values of msdu_len. Let R be the tailroom
left after the meta header is pulled; the RX buffers are 8-aligned at fill
and the meta header is 7 bytes, so in practice offset is 1.

- At msdu_len == R the payload skb_put() fills the buffer to the end, and
  the following skb_put(msdu, offset) advances the tail past it. skb_put()
  calls skb_over_panic() -> BUG() before anything is copied: a
  device-triggered kernel BUG (denial of service).

- At msdu_len == R - offset both puts fit, but msdu->len is now
  msdu_len + offset, so memmove(msdu->data + offset, msdu->data,
  msdu->len) writes offset bytes past the end of the buffer, onto the
  first byte(s) of the adjacent struct skb_shared_info. This is a real
  out-of-bounds write (CWE-787) of offset bytes (one byte in the geometry
  above). The byte written there is copied from the last byte of the
  DMA-mapped buffer, so its value is chip-controlled; the downstream
  effect of a corrupted skb_shared_info was not analysed.

The msdu_len originates from the chip's HTT offload meta header, not from
an over-the-air peer, and the host advertises rx_ring_bufsize =
HTT_RX_BUF_SIZE (2048) to the firmware, so an honest value leaves ample
margin; reaching either condition requires firmware that reports a value
larger than the advertised rx_ring_bufsize.

Compute offset before the length check, require msdu_len + offset bytes of
tailroom so an over-long frame is dropped instead of panicking, and move
only the msdu_len payload bytes (msdu->len - offset) so the memmove() stays
within the buffer. This closes both the BUG and the out-of-bounds write for
any offset, without relying on offset being 1.

The issue was identified by static analysis and by reading the driver at
v7.4-rc4. It was not triggered on real or emulated hardware; the fix was
compile-tested only (drivers/net/wireless/ath/ath10k/htt_rx.o builds clean
as a module on an x86_64 v7.4-rc4 config with CONFIG_ATH10K=m) and was not
runtime-tested.

Found with AWP (https://github.com/canonical/awp).

Fixes: c545070e404b ("ath10k: implement rx reorder support")
Assisted-by: Claude Opus5.5 (Frama-C) <noreply@anthropic.com>
Signed-off-by: Fabrice Derepas <fabrice.derepas@canonical.com>
---
 drivers/net/wireless/ath/ath10k/htt_rx.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/htt_rx.c b/drivers/net/wireless/ath/ath10k/htt_rx.c
index ab2d373b4..71d77ac09 100644
--- a/drivers/net/wireless/ath/ath10k/htt_rx.c
+++ b/drivers/net/wireless/ath/ath10k/htt_rx.c
@@ -3226,7 +3226,12 @@ static void ath10k_htt_rx_h_rx_offload(struct ath10k *ar,
 		skb_put(msdu, sizeof(*rx));
 		skb_pull(msdu, sizeof(*rx));
 
-		if (skb_tailroom(msdu) < __le16_to_cpu(rx->msdu_len)) {
+		/* The realignment below moves the payload forward by offset
+		 * (1..4) bytes, so the length check must account for it too.
+		 */
+		offset = 4 - ((unsigned long)msdu->data & 3);
+
+		if (skb_tailroom(msdu) < __le16_to_cpu(rx->msdu_len) + offset) {
 			ath10k_warn(ar, "dropping frame: offloaded rx msdu is too long!\n");
 			dev_kfree_skb_any(msdu);
 			continue;
@@ -3237,11 +3242,12 @@ static void ath10k_htt_rx_h_rx_offload(struct ath10k *ar,
 		/* Offloaded rx header length isn't multiple of 2 nor 4 so the
 		 * actual payload is unaligned. Align the frame.  Otherwise
 		 * mac80211 complains.  This shouldn't reduce performance much
-		 * because these offloaded frames are rare.
+		 * because these offloaded frames are rare. Move only the
+		 * msdu_len payload bytes (msdu->len - offset), not the
+		 * just-added padding, so the memmove() stays within the buffer.
 		 */
-		offset = 4 - ((unsigned long)msdu->data & 3);
 		skb_put(msdu, offset);
-		memmove(msdu->data + offset, msdu->data, msdu->len);
+		memmove(msdu->data + offset, msdu->data, msdu->len - offset);
 		skb_pull(msdu, offset);
 
 		/* FIXME: The frame is NWifi. Re-construct QoS Control

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.53.0


