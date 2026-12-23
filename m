Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46EDF606A31A
	for <ath10k@archiver.kernel.org>; Wed, 23 Dec 2026 16:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mgyENbhV;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=hBIYncZu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uYaDvZnXEafdEcrAQWj/1F5Fd34vjNZTgthjttfGyC4=; b=mgyENbhVeNdHqr
	buAu+wCmcO47gT+yMAZvwv5tQaqMGDZMrAeV9HCwWyTfPZ8mRIjDWj3HtFCgojOJV/M835e/0fMTY
	EvOPFhrEAYSSpeV2ynCLMEdtqPMGOGml1gNc92L8FfapvwfGLvL9JMEjZEAAahBLtf8yUqhKFuBRX
	p0TA7thn/KO6eO6Tx0JHsegcl7lAsyFcAA54uqilXQeW2y8IqGXpIs8/J/p1IG3BjlYz6RykacXDq
	O8RB+zMv5U598A//4tJtVWxR0HyjxLyFaP83dMfntM5dqXS3zYl9pw2iYFErDJpyDtGW+2y/6kH/x
	cDUCQNC7psx0yKw+D5Bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOuy-0000000DmJx-3UBi;
	Wed, 23 Dec 2026 16:10:20 +0000
Received: from mxd-3-711.seznam.cz ([2a02:598:96:8a00::1200:711])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOus-0000000DmEn-0Al3
	for ath10k@lists.infradead.org;
	Wed, 23 Dec 2026 16:10:17 +0000
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-lzmf6
	(smtpc-mxd-64cc55b57b-lzmf6 [2a02:598:96:8a00::1200:711])
	id 7c2e9a6e82da28c47ca01476;
	Wed, 23 Dec 2026 17:10:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798042205; bh=uYaDvZnXEafdEcrAQWj/1F5Fd34vjNZTgthjttfGyC4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=hBIYncZu3i/0ZGTTXEUL8vadWnk8iILGM7VahYCKIlZwQ8HoBsWKj1llDsKsLr60a
	 YUYK0nZCy8Sng6LWv7SNprPO0Ou4Y2h2JEQyN2s1hYggPNV0Sl20tToeaoFviHAixU
	 T4D4udAyTfMMaTuezSMXN/rWfiyy/A644QodkR4BNFCCl9HK33yzum0lV5dUhCqICB
	 bbSFlU143nVSSAMYgj61865icmGk/zOIgcjH4SI+LlI4ZUECprOaOi/1RxwrX9OZCt
	 bWa8YqIyTCeUKDR1FsmgMMNxPisCuL5si6Hg3tX+dQOw2RDv/81/Ra7FUmvGj6GMJc
	 TnwvWfzylxCaQ==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-k67kg (szn-email-smtpd/2.1.9) with ESMTPSA
	id a3600d9e-f5de-43da-843f-111446ffd835;
	Wed, 23 Dec 2026 17:09:34 +0100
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
Subject: [PATCH ath-next v3 5/5] wifi: ath10k: usb: remove the experimental status
Date: Wed, 23 Dec 2026 17:08:34 +0100
Message-ID: <20261223160835.23435-6-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223160835.23435-1-tomaspaukrt@email.cz>
References: <20261223160835.23435-1-tomaspaukrt@email.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_081014_241534_CCB6AD3C 
X-CRM114-Status: UNSURE (   9.66  )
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

The USB support is functional now. A QCA9377 USB device can be probed,
started, stopped, unloaded and connected to a protected network, so
remove the warning that tells the user not to expect anything to work
and the experimental status from the Kconfig entry.

Tested-on: QCA9377 hw1.1 USB 0.0.0.111
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
Reviewed-by: Andrey Bondar <a.bondar@8devices.com>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/Kconfig | 5 ++---
 drivers/net/wireless/ath/ath10k/usb.c   | 3 ---
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/Kconfig b/drivers/net/wireless/ath/ath10k/Kconfig
index efb9f022d8c6..a727cd73ec09 100644
--- a/drivers/net/wireless/ath/ath10k/Kconfig
+++ b/drivers/net/wireless/ath/ath10k/Kconfig
@@ -34,11 +34,10 @@ config ATH10K_SDIO
 	  This module adds support for SDIO/MMC bus.
 
 config ATH10K_USB
-	tristate "Atheros ath10k USB support (EXPERIMENTAL)"
+	tristate "Atheros ath10k USB support"
 	depends on ATH10K && USB
 	help
-	  This module adds experimental support for USB bus. Currently
-	  work in progress and will not fully work.
+	  This module adds support for USB bus.
 
 config ATH10K_SNOC
 	tristate "Qualcomm ath10k SNOC support"
diff --git a/drivers/net/wireless/ath/ath10k/usb.c b/drivers/net/wireless/ath/ath10k/usb.c
index 5fedb7438687..f026c46f9c53 100644
--- a/drivers/net/wireless/ath/ath10k/usb.c
+++ b/drivers/net/wireless/ath/ath10k/usb.c
@@ -1080,9 +1080,6 @@ static int ath10k_usb_probe(struct usb_interface *interface,
 		goto err_usb_destroy;
 	}
 
-	/* TODO: remove this once USB support is fully implemented */
-	ath10k_warn(ar, "Warning: ath10k USB support is incomplete, don't expect anything to work!\n");
-
 	return 0;
 
 err_usb_destroy:
-- 
2.43.0


