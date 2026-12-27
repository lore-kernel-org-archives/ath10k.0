Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E57D606A325
	for <ath10k@archiver.kernel.org>; Sun, 27 Dec 2026 20:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rodGtT6Y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kvkpn02I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=il+Tc5uIw4nqV3mI+GmkqVz6sI1bdvnHA0SzmY14UaI=; b=rodGtT6YLhOG3sznfP9Rmt/Vja
	wNyxcvFRMRMi+le2D3yITcKPhXjCWAz4CrmQVu9bxvyWssDIKYxRW7gDV1WAvLokMUy6iuQEDA8CO
	M01CCpe9SdZYy4EilorEEmvAISs5Yx5rh6DmF8btfNGDvnK1R9XWDS2Y9nJdUredJy2S3CiAqx+mx
	eyC7LiimMHnAeytJAQdBWxEoMYH7P11CAqzu8zLd038cdJoy0THl4JFAuKTXo8LRsAUPYeOFAr05z
	Th+R4ToHZRwCJFEPBSFUXX8TEo1J6HVmQqHDU1SXgN1CWwlbhSG2aNuCUQmyozmI0r41zfOk3M4ta
	v0N1wf1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhvEi-00000001IM6-3Fhd;
	Sun, 27 Dec 2026 20:53:00 +0000
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhvEf-00000001ILg-2eHU
	for ath10k@lists.infradead.org;
	Sun, 27 Dec 2026 20:52:59 +0000
Received: by mail-dl1-x122f.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso6173514c88.0
        for <ath10k@lists.infradead.org>; Sun, 27 Dec 2026 12:52:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798404776; x=1799009576; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=il+Tc5uIw4nqV3mI+GmkqVz6sI1bdvnHA0SzmY14UaI=;
        b=Kvkpn02IPvyytgey4/O+zMOOj33NQuq6FvDY+LfuQFJyoW+T89li0Di7VmQ08QDpHB
         qdjvTEBJA+6/Y5rLtOQEcFCFNdHObUDcrrp1yZfuRgoZ8NgsJlhrEVbewtpTneZdHRe4
         +Ab6IBvHW0t5WABExU5zQzSWvEvnUpxFaGX3O9ncI2ccTg3sGTJ8PHkNPqKLypwhlQXG
         CX+SizByzoqQnjRfuAsOaKbRiKQ8JjDA1cLoRtA61EUFJl9gI1+YuxPUy6JD+PnG6n5C
         kDEgEWby4VQU7exAwsH6uZ7G2cOFjtsfJ09LfxAjB4/TqkX1PhwTaJ4ynMt4jEOsyzzC
         STag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798404776; x=1799009576;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=il+Tc5uIw4nqV3mI+GmkqVz6sI1bdvnHA0SzmY14UaI=;
        b=VPDEWRQHf96Xnt1Ph3uMfIEHCjRUlIO4WuYXRJN4yDYuA8O96s/Cqq5IaH1bWRv/b1
         JJRPkdV1RbcZDd/dJ5Rv17uaIO9t5E07CwI2wLEH36sQnug8et2F483pyPsV3A4xXzL/
         bZ3DqZbj/NEgjwaihfK7OM/V4IgdObiBFYFVTX/Ut0Mq6L2uV1O4pWpXgeUJHwrYlQX4
         Tjom0axsKUNzTCM4yK6sW20fe+Jx2kPmkH9Sp9Vzrr0kHOGLkaTcMUIZE5/awGkvirBy
         CyHInKhe7GIQ2HnP/UIwQEgBW3q0UYhqg1rDbdvGsP+1o8o5HtPv81AkSPXQADvdqFn4
         4HcQ==
X-Forwarded-Encrypted: i=1; AL+hErEgGccRUIAoC3NJq7O8xfG6nSf/0wwpeOOjeSeyDxeO5tu+MhaGfJObE0EIVt7p0Xw4iuEqjEU=@lists.infradead.org
X-Gm-Message-State: AB4q+uHSYPp6F80fX9cQVwmT3X3X0g+JcCGaTVcI5LqhbW/BCBIW4W/h
	yYotODQW0ApiV7/d5DBx8Z2QrTjqpHuhQn8arrU9v28V41h/Ju+xTFYf
X-Gm-Gg: AZFdTZeOSL5fn1rk/pzuauay2qOFMf5MkTfjwfr06va+0rQQ9PXfQhSTJf5Y5QgDjmr
	rQ5/NDur7W5jbE0pUI0adh+mF8EAKnmdx/wIoKZFX+ScVsVEd+5Z9zxt5PyEnoN9DeRPLyeGD7V
	obOzWGdxVnp38zTO7leG1NFXUH7aokXx9tmP3QTBd6GS/bu+TfdpcZp7XNb31XKB87y5AZHYNjF
	xCpUs88AAlYM4IGp/i0BHXEztHCfw7cZfY8GXo72xMABoPehIg/Gs/KKRM5Beu+OctZQHmToWwB
	22upNm8efk0PDVBEGHNUyM/t9scxeQCaB3aRrtReRO42LaVBaG+Uw5yztTWClb0Oh3O+kZqBnj/
	j6foSkXjzyUqiabtDKhQLw/ASXv//KKHN/NyIKNqSqjVVzL5ryKFMRqG2HGhNPXGHiRtiI7P5XJ
	Rf65JUJruUde6AfkFQNTegP43BIEPTJWonn5VmmugDs20oXID4LYsYmfjWn3JipqrrIiACXc599
	HtOOg4baJkjZqyQF8lPOQLHdssrXFZhAxpYvFbsQ5oFov2yKHsJT9b7theF4xJu3iFGPhSUlG57
	pCU/H28iAenam5XB4gOJ7s/JKgfquvkQfLXvekbcm4d+AsxP9rP/2vlmpAGk
X-Received: by 2002:a05:7300:2383:b0:389:acac:40f1 with SMTP id 5a478bee46e88-38b27b00d42mr26754700eec.29.1798404775978;
        Sun, 27 Dec 2026 12:52:55 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm42630613eec.8.2026.12.27.12.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:52:55 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Sun, 27 Dec 2026 17:52:50 -0300
Subject: [PATCH] wifi: ath10k: snoc: always disable and enable the
 interrupts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-ath10k-snoc-irq-balance-v1-1-5ccd6928317d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CMBBA4auQWTtJ25Tx5yqGRSmjjJoiHSAkh
 Ltbdfkt3ttAOQsrXKoNMi+iMqQCe6gg9iHdGaUrBmccWeeOGKbemidqGiJKHrENr5Aioz+T78h
 SfSIDpX5nvsn6O1+bv3VuHxyn7w72/QMcU48sewAAAA==
X-Change-ID: 20261227-ath10k-snoc-irq-balance-4964d6165860
To: Jeff Johnson <jjohnson@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Douglas Anderson <dianders@chromium.org>, 
 Casey Connolly <casey.connolly@linaro.org>, Kalle Valo <kvalo@kernel.org>, 
 Kang Yang <kang.yang@oss.qualcomm.com>, linux-wireless@vger.kernel.org, 
 ath10k@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798404772; l=3166;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=V7SHXZ2g6vdZCBbQJw0p4roP8MGlgSQfiFVroA85+FA=;
 b=V3oNW4Ov+TIja7lQn1T3oMLviJUmxuL+4wiGKrAu5yCoLfHGOA/3QnxYWOVYbVA4qUImyfJrm
 ripYmrRg7klAgfFyCp06/Of1bgk8OmFlvzkS1o25JagnCBp+pn9f4QH
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_125257_709680_8EEBFE81 
X-CRM114-Status: GOOD (  13.60  )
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

When the modem restarts while the interface is down, bringing the
interface up fails, and so does every later attempt:

  ath10k_snoc 18800000.wifi: failed to connect htt (-110)

ath10k_snoc_hif_stop() skips disable_irq() if ATH10K_FLAG_CRASH_FLUSH is
set, and ath10k_snoc_hif_start() skips enable_irq() if
ATH10K_SNOC_FLAG_RECOVERY is set. With the interface down the interrupts
are already disabled when the firmware goes away and the driver sets both
flags, so the next start leaves them disabled. That start fails and its
error path disables them once more, so later starts fail the same way.

A restart without a firmware crash, as from debugfs, sets only the first
flag, and each interrupt then warns "Unbalanced enable for IRQ".

The stop skipped the disable because it used to write copy engine
registers, which must not be accessed once the firmware is down. Since
commit 170c75d43a77 ("wifi: ath10k: Don't touch the CE interrupt
registers after power up"), ath10k_snoc_irq_disable() only calls
disable_irq(). Drop both conditions.

Fixes: 170c75d43a77 ("wifi: ath10k: Don't touch the CE interrupt registers after power up")
Fixes: 1650d32b92b0 ("ath10k: snoc: fix unbalanced IRQ enable in crash recovery")
Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
Tested on a Motorola Moto X4 (SDM630, WCN3990, firmware
WLAN.HL.1.0.1.c2-00498-QCAHLSWMTPLZ-1), on a 7.3-based tree: after a modem
restart with the interface down, bringing it up failed in every boot
without this patch, and with it Wi-Fi associates again. The unbalanced
enable warnings after a restart from debugfs are gone too.

Patch 1 of Kang Yang's recovery series [1] fixes a separate problem after
the same modem restart: the next firmware crash is not recovered.

[1] https://lore.kernel.org/ath10k/20261201-recovery-v4-v5-1-f980968eec16@oss.qualcomm.com/
---
 drivers/net/wireless/ath/ath10k/snoc.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/snoc.c b/drivers/net/wireless/ath/ath10k/snoc.c
index 356d9c61d5a7..1593e4c6c550 100644
--- a/drivers/net/wireless/ath/ath10k/snoc.c
+++ b/drivers/net/wireless/ath/ath10k/snoc.c
@@ -925,8 +925,7 @@ static void ath10k_snoc_buffer_cleanup(struct ath10k *ar)
 
 static void ath10k_snoc_hif_stop(struct ath10k *ar)
 {
-	if (!test_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags))
-		ath10k_snoc_irq_disable(ar);
+	ath10k_snoc_irq_disable(ar);
 
 	ath10k_core_napi_sync_disable(ar);
 	ath10k_snoc_buffer_cleanup(ar);
@@ -941,9 +940,7 @@ static int ath10k_snoc_hif_start(struct ath10k *ar)
 
 	netif_threaded_enable(ar->napi_dev);
 	ath10k_core_napi_enable(ar);
-	/* IRQs are left enabled when we restart due to a firmware crash */
-	if (!test_bit(ATH10K_SNOC_FLAG_RECOVERY, &ar_snoc->flags))
-		ath10k_snoc_irq_enable(ar);
+	ath10k_snoc_irq_enable(ar);
 	ath10k_snoc_rx_post(ar);
 
 	clear_bit(ATH10K_SNOC_FLAG_RECOVERY, &ar_snoc->flags);

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-ath10k-snoc-irq-balance-4964d6165860

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>


