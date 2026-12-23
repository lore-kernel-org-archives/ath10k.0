Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3856606A338
	for <ath10k@archiver.kernel.org>; Wed, 23 Dec 2026 16:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kwxq+9S7;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=qNG9C7fz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YRJq8djn9eLufF1iZxSH9ciOwgbRu7iXtlJUg93uRyg=; b=Kwxq+9S78Vqv37
	/o9TNGVfmoIYCGSvAkPkHcUHWShYDhiWRkR/dq7o6rWHPsv1csitmgPhVz/Dz7ie0l1Z3QZEhJo8I
	MWIDtRW6LwWpXO2xCXmFqGoOtLQoync6aQag3gg77OPIU5Zryit3UZIcKBM1yL+js0uBVb/DpCwhl
	tx4Y2c4A0zx6H/HaYqR46v0A5rdEgg5ZIH9Bv6yUIe6c3j4sLwMSISo+y7czH6MiiAsgU+4myhLjp
	6W4G7LBxCh4ik9KJQjtNiSO2TzWD8w8kaY3869OxsNZCDFygUl608Wr6Zf40V0DXS5SSGcrSzuurb
	dU/n7lLPo+Ue4BdJajMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOul-0000000Dm9r-0eig;
	Wed, 23 Dec 2026 16:10:07 +0000
Received: from mxd-1-a11.seznam.cz ([2a02:598:128:8a00::1000:a11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOuh-0000000Dm7T-48vj
	for ath10k@lists.infradead.org;
	Wed, 23 Dec 2026 16:10:05 +0000
Received: from email.seznam.cz
	by smtpc-mxd-5dbf88b787-cbvv8
	(smtpc-mxd-5dbf88b787-cbvv8 [2a02:598:128:8a00::1000:a11])
	id 1e66b2e5e092004f1ee83cfd;
	Wed, 23 Dec 2026 17:09:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798042194; bh=YRJq8djn9eLufF1iZxSH9ciOwgbRu7iXtlJUg93uRyg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=qNG9C7fzo5v7vfd0/1RgNnSo0E+aWJMvTe+uOGaopFYums7I/QKBY/FxwttlJBLXi
	 yyEuO5gZs49+l5tFxptI5mwKHuIpWUjs7B4iB6+qTRb1RCeIcC3NCT8B/7+EVEhO4P
	 j92MAtLvR3b/iuZgkxq9nUI0mzZWmzT3I02kAWiqJ1ScrS36BlOkH1d6crOkEYTLfo
	 s+DppiiXp4GRl46Igd9CBq8QhSh3/Gr6OtFu6aW9Xw0u7C60SWaoDRyxPFC3ZsjiFC
	 Jokr+w5kJTzjtaE+VUVq9Qf3dODxy4ZZA+kyvjzzFPBcS0diu+/S8fO+b3/fQV6ZHs
	 uuubWM9ewV/mw==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-k67kg (szn-email-smtpd/2.1.9) with ESMTPSA
	id 0045c6e1-6d58-49a7-bd0b-3ba0ed7b5650;
	Wed, 23 Dec 2026 17:09:27 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: jjohnson@kernel.org,
	loic.poulain@oss.qualcomm.com
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	a.bondar@8devices.com,
	felix@kaechele.ca,
	david@ixit.cz,
	mick@yoxcu.de,
	Tomas Paukrt <tomaspaukrt@email.cz>
Subject: [PATCH ath-next v3 4/5] wifi: ath10k: usb: add device ID for Atheros QCA9377-7
Date: Wed, 23 Dec 2026 17:08:33 +0100
Message-ID: <20261223160835.23435-5-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223160835.23435-1-tomaspaukrt@email.cz>
References: <20261223160835.23435-1-tomaspaukrt@email.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_081004_172686_3E8DA896 
X-CRM114-Status: UNSURE (   8.03  )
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


