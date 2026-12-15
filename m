Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BEA9606A322
	for <ath10k@archiver.kernel.org>; Tue, 15 Dec 2026 20:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nkI1x0vI;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=J0tlsvlI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YRJq8djn9eLufF1iZxSH9ciOwgbRu7iXtlJUg93uRyg=; b=nkI1x0vIZc6ys5
	BR3E0ApizpgHXIRgh5OUaMEQNjH+Xk7HFtxXRGanX8XFSyTlxKTwCbDruynCz42BYdMLCV0er6mQi
	KMFGJn4QgpdComUG/7EUGlinyGXVI4JT1d3IOnS4NFj8C0PngvqYOwKsKy8l1l3wLikYyiH9qJE+H
	RJ9RRkMawLN43v/X2g8TvlR9aCFNgjSHXzX09C/zvh0Hf9BgTRKtLaDb3yTm9EkFUw6gWPChhAFQ6
	2ZoQFQjVABOo1/cW+yhPx5enTcITZ01YQ3pIGqxXFrgzH5p8qYniOjyW7NtWnwSArmTWd8G1AcNtJ
	lXyahT8d6TG/TbQmYFMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZTh-0000000BbG0-2wsd;
	Tue, 15 Dec 2026 20:50:29 +0000
Received: from mxd-1-a11.seznam.cz ([2a02:598:128:8a00::1000:a11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZTV-0000000Bb8W-49Uv
	for ath10k@lists.infradead.org;
	Tue, 15 Dec 2026 20:50:27 +0000
Received: from email.seznam.cz
	by smtpc-mxd-5dbf88b787-cbvv8
	(smtpc-mxd-5dbf88b787-cbvv8 [2a02:598:128:8a00::1000:a11])
	id 2fd21c89d126ae232f5c9291;
	Tue, 15 Dec 2026 21:50:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797367809; bh=YRJq8djn9eLufF1iZxSH9ciOwgbRu7iXtlJUg93uRyg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=J0tlsvlIBeuOnvEtQwQBd1MCpLspRHl9pX9a8JY8OvEojVKzI+1DhRmyvVTDswGGG
	 Ngl6TPD4nobSNNGrzq6Ot5iAW/bSOYVDZd2HyIRNJTkJvSZpBADQ56OQtaUrVUZF0H
	 WHdXNoBKhIf4EYUS1LXMeLk0o/mD0uVrzrfKPssMKdsht7mvHDl+eImEn54p098iqZ
	 zUYm0uI1fPubR4OJWsTAGRMOlMIx0XumEf8jH+jZDt0E7FUFzb50OuYOZvxFO/sjJX
	 Oo1FF5h6TD60Y4Qv6A+NVJDNtTxELYf/lkcr+Ke4LY0Ikkj5Pd1l9TQFmPxxhgVDwd
	 QnnZl5BtjbYcg==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-d844dc688-9l6df (szn-email-smtpd/2.1.8) with ESMTPA
	id a44cffb5-11a2-4ef0-9a03-4b2d2473bbe5;
	Tue, 15 Dec 2026 21:49:24 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	loic.poulain@oss.qualcomm.com,
	a.bondar@8devices.com,
	felix@kaechele.ca,
	david@ixit.cz,
	Tomas Paukrt <tomaspaukrt@email.cz>
Subject: [PATCH ath-next v2 4/5] wifi: ath10k: usb: add device ID for Atheros QCA9377-7
Date: Tue, 15 Dec 2026 21:48:25 +0100
Message-ID: <20261215204826.32040-5-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215204826.32040-1-tomaspaukrt@email.cz>
References: <20261215204826.32040-1-tomaspaukrt@email.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_125018_305939_8738E04C 
X-CRM114-Status: UNSURE (   7.91  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add USB device ID for modules based on Atheros QCA9377-7 chipset like
8devices BLUE bean or SparkLAN WUBQ-159ACN.

Tested-on: QCA9377 hw1.1 USB 0.0.0.111
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
Reviewed-by: Andrey Bondar <a.bondar@8devices.com>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/usb.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath10k/usb.c b/drivers/net/wireless/ath/ath10k/usb.c
index 45807498c433..5fedb7438687 100644
--- a/drivers/net/wireless/ath/ath10k/usb.c
+++ b/drivers/net/wireless/ath/ath10k/usb.c
@@ -1155,6 +1155,7 @@ static int ath10k_usb_pm_resume(struct usb_interface *interface)
 
 /* table of devices that work with this driver */
 static struct usb_device_id ath10k_usb_ids[] = {
+	{USB_DEVICE(0x0cf3, 0x9378)}, /* Atheros QCA9377-7 */
 	{USB_DEVICE(0x13b1, 0x0042)}, /* Linksys WUSB6100M */
 	{ /* Terminating entry */ },
 };
-- 
2.43.0


