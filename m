Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CE2606A31A
	for <ath10k@archiver.kernel.org>; Mon, 30 Nov 2026 21:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gjPukCJr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suuHY8lD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SCHFEf29y/b7nPWj4T95kX6HgA5MBaO0bi2RRXQS6kE=; b=gjPukCJrCdfQY2jN5zy1P513EQ
	XV863RpNwtKMcUa0jPDrzcsYEvX0V+BOt3DfWfVKS4iF7pUE3AsJLachDv6RS8PhV7QxLfGpgelSU
	yvBrB/aQVzxj0sHEAisrPH64tx6hVm08u5p+pTqK1XWYaKDcXhUBJF1fYwVD42rbly6j/UqJTDowG
	jUUXJ8NYae2Hi5/ILun7LX+m0WmVAbxe7lVsN+M+bEc8zlNruMawn4g/dpEvAlosdW1Yw4CIvyHb2
	cpIIpA90ljQIsrVIdSg09VRpzwjsvHiF92abQZm+FqVGLj/o+tbXZYfAI0+XkR0srVALGAjXIwu7S
	xADpMjRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8r5-00000005rb1-2ryS;
	Mon, 30 Nov 2026 21:24:11 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8r2-00000005raI-1HJ2
	for ath10k@lists.infradead.org;
	Mon, 30 Nov 2026 21:24:09 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1b546061d58so752128c88.1
        for <ath10k@lists.infradead.org>; Mon, 30 Nov 2026 13:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073847; x=1796678647; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCHFEf29y/b7nPWj4T95kX6HgA5MBaO0bi2RRXQS6kE=;
        b=suuHY8lDZyFzWw0x+SpAp8szVHD2Dd4TRFvOv01LBA+d1iH1WKQUC4w5BXhchvqpL7
         G/Na9+PmSicBn52O5YBzQ4zi/JPZsY/auh6s7LTpaSnSjnlqcr4laISPHHZNAtc9/zEO
         DG8Y7od+6YV9p1XX54VHD8ZtE4ymi+QNC1fai1Lg+MmJc+I/jrr8KFXI9xuuRSkU/V9v
         fp0jWd3t460bemtuiOV+dodvpZRs9+0guAFnKKMAKI2cKs3/racTlszvhzeinLifMKzA
         +fyxhpYOit5bHrokmUAjjDEpxeiXR1ghnMKC25yygiTasQAY2pOG+oqbh2AbNdvo+5VY
         G4Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073847; x=1796678647;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCHFEf29y/b7nPWj4T95kX6HgA5MBaO0bi2RRXQS6kE=;
        b=xj96pWKIQuN4tzyCxV06X3S9xdZZu4DrA36juZaEqao27oA/BXbuswgw7PPigcAUBZ
         BglTMzCw8zg3gXvPkCyRpbw1Usmu4XN8cQhTLrLhN40pRQMtQrwezE8x8G7xX+MYvww+
         OkcTaQPszdqz5JM0xYAbUM7kF8pFSdJhrwKWkpF8eXMYym/pUpHYOnE0m3K5LTkuxzSp
         sJgIyufaO0AQ2Eudz+/WbvXv6DQRq7KR+anqeKhk/SP6/UVpQJIw9+6ZxqYlw2ALU6Sb
         +04T1ZjVxaH6I2x9mnQr0dpo6S9rs+usSKjX8ZnwwjllF0fpxgf/CaXM7iJ5EvMucZwp
         hOqQ==
X-Forwarded-Encrypted: i=1; AL+hErE7JVWB8zhz+wMKsJAsosvPMumcGqsh+mao4H/6eVIwEqcsN94gQ9mi9NU2Sx7zcrvq6PBzmi4=@lists.infradead.org
X-Gm-Message-State: APuU4Z8VfswRXuypqBNl1qK4zRHv6unH9WlSHBDoSm6HYmJRl8w1XZWJ
	G3E3OUEqCqfHUbpHrEkYTE2OLxndzbhOJA+1Wo3fy2tYtuSF2C1Y/0ba
X-Gm-Gg: AZFdTZcm4n3Flwm50J+pLhJmp7LFHoE4JVSNC0x4aXqRGyLjsBf5jKZK+TIXjYUU9gc
	xQsFtdI2moK5ABCWaj1IO06Y2iUTfpdesZG6HBhBZIPhVk4qiKIfts7Hp8ZjHEaJSzL7Iw0Ec0S
	XZEYvS3wvJiptlyT6LsYV3+Z1cosOupaC4S8wXaGM/EJCq70Ze/ynFuFANoW5tN9VCe97/8ZXEm
	g5iFhf6zZdwCw7sPMNbP+8cTxaLteU6+dg/Z16hyT94Wj0py6O70knHBrmqDEpyUJyy+Vy6mH+0
	AMwl8PtckNQAVTKMzsn9nG8QhjJQX7zQkfq7QWlYAjhVLakKmzt/ZnfP5v5dKzSa0JmE/DxNALQ
	Q+87VsJuEPeIKkMdBzeC5ntt9JbvnQ+Zm5zeA1q98Um3NmLxSuNVG+t5XONSSGusZxaK5rvCc8i
	+1jtmZqP1oUQ7gRMAId8P1l7tYnXUJHDjnCORO2dk3NnSDHDjXxkQn/ZsVrf8yYjkMyFtJERtc+
	Z+tJ5/dkaQm6KiRuybci7qo6JoO1QS5A52C8ve5u+Gqb8o8oROMpXevSbUGWgwBy1qbxZUVdrGZ
	+SJr3ObVPAOUuGncDbLcz8X6zsJo/XgrVLC1DZ+jxsUW5sQpMHUD0SuI31YCwy8QWAvu4g==
X-Received: by 2002:a05:701b:2202:b0:1b5:b713:5863 with SMTP id a92af1059eb24-1b5b7135915mr1919911c88.20.1796073846880;
        Mon, 30 Nov 2026 13:24:06 -0800 (PST)
Received: from Mac.lan ([2409:40d2:2011:872e:149d:8a23:4a2a:c3f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm130562949c88.9.2026.11.30.13.24.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 13:24:06 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: jjohnson@kernel.org
Cc: kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: ath10k: validate skb length for WMI mgmt rx ext_info
Date: Tue,  1 Dec 2026 02:54:00 +0530
Message-ID: <20261130212400.85543-1-ertanuj96@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_132408_345846_7219C0BD 
X-CRM114-Status: GOOD (  10.62  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the WMI_RX_STATUS_EXT_INFO flag is set in a management frame rx
event, ath10k reads sizeof(struct wmi_mgmt_rx_ext_info) (8 bytes)
starting at ALIGN(msdu_len, 4) from the skb. However, the bounds check
only validates that skb->len >= msdu_len, not that the skb is large
enough for the aligned offset plus the ext_info struct.

If msdu_len is close to skb->len (e.g., msdu_len=99, skb->len=99),
ALIGN(99, 4)=100, and the 8-byte ext_info read accesses bytes
[100..107], up to 9 bytes past the validated region.

Add a bounds check ensuring skb->len is large enough for the aligned
buffer length plus the ext_info struct before accessing it. Both
ath10k_wmi_op_pull_mgmt_rx_ev() and ath10k_wmi_10_4_op_pull_mgmt_rx_ev()
are fixed.

Fixes: 7d5efd088833 ("ath10k: parse Rx MAC timestamp in mgmt frame for FW 10.4")
Cc: stable@vger.kernel.org
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
---
 drivers/net/wireless/ath/ath10k/wmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless/ath/ath10k/wmi.c
index e57588c..91142ab 100644
--- a/drivers/net/wireless/ath/ath10k/wmi.c
+++ b/drivers/net/wireless/ath/ath10k/wmi.c
@@ -2346,6 +2346,8 @@ static int ath10k_wmi_op_pull_mgmt_rx_ev(struct ath10k *ar, struct sk_buff *skb,
 
 	if (le32_to_cpu(arg->status) & WMI_RX_STATUS_EXT_INFO) {
 		len = ALIGN(le32_to_cpu(arg->buf_len), 4);
+		if (skb->len < len + sizeof(struct wmi_mgmt_rx_ext_info))
+			return -EPROTO;
 		ext_info = (struct wmi_mgmt_rx_ext_info *)(skb->data + len);
 		memcpy(&arg->ext_info, ext_info,
 		       sizeof(struct wmi_mgmt_rx_ext_info));
@@ -2390,6 +2392,8 @@ static int ath10k_wmi_10_4_op_pull_mgmt_rx_ev(struct ath10k *ar,
 
 	if (le32_to_cpu(arg->status) & WMI_RX_STATUS_EXT_INFO) {
 		len = ALIGN(le32_to_cpu(arg->buf_len), 4);
+		if (skb->len < len + sizeof(struct wmi_mgmt_rx_ext_info))
+			return -EPROTO;
 		ext_info = (struct wmi_mgmt_rx_ext_info *)(skb->data + len);
 		memcpy(&arg->ext_info, ext_info,
 		       sizeof(struct wmi_mgmt_rx_ext_info));
-- 
2.43.0


