Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3E8606A31D
	for <ath10k@archiver.kernel.org>; Tue, 15 Dec 2026 20:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FthcNPOe;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=JZn2kLQj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uYaDvZnXEafdEcrAQWj/1F5Fd34vjNZTgthjttfGyC4=; b=FthcNPOe0LeK3q
	jQ6sv3MoRhpAFLNmfF0fzffCjpfDE04Dwj1bLBDZH5nfqeOE8qA6YOUxWId0GFD3TSSIzV03cRcwg
	maEr04Js6GZX/jJ3XFAR9/Yh2iPnQEAi6gES29xqCMp51DlFXpV7IOixq1ftpaOaDe3c9FmdUxKP1
	nmcsEEQ64c9BpYRcfeonAofa9go29vW81Ui0/vQjp5+E42Cen8CljxHk9enTbErCNVe0sxkReP974
	q80HrEKEwBi6jKwPLIeGhPE7PX1tVoplskwYDzU4KDeCvqvmxaeGyiIyxDJ3jR3CiW9Au5uwiJSST
	B9bj+QTeoJk9y8bwuDMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZTG-0000000Bavs-2CBs;
	Tue, 15 Dec 2026 20:50:02 +0000
Received: from mxd-2-a10.seznam.cz ([2a02:598:64:8a00::1000:a10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZTC-0000000BaqO-12A5
	for ath10k@lists.infradead.org;
	Tue, 15 Dec 2026 20:49:59 +0000
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-5nwbq
	(smtpc-mxd-64cc55b57b-5nwbq [2a02:598:64:8a00::1000:a10])
	id 7c520de682a6bf4c7cdc83fe;
	Tue, 15 Dec 2026 21:49:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797367789; bh=uYaDvZnXEafdEcrAQWj/1F5Fd34vjNZTgthjttfGyC4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=JZn2kLQjvcq9YtakpSdJxABp5FeLBptbDoT3X4RIMMGL6pvfNUMj9TUOeTibjgQws
	 3apAhhzAcwbLg1IILPWnKp9MmB2gM6LuKwRpRzVuiVXZkMWr6XQxHknkO6aKP1xNXe
	 jLHjmWv7jEVk0L5jdIe1ihVfZamubkkySfP5+buq/Hl9tlHT1kxXnAzpVg9ozNvdQh
	 GbdxWb52pf77iCs4DABUJiGAjM72+9rxrWszbvkSEcqz8IAtgmMIgErq/vIjL4Ci0U
	 0EmoSMv9R1otb7X7vvB+4s5WkAuOQiiRSnmhBwdc/ZvTcdlxMzvkXy1343+khFlqlk
	 8XUoK4F4hvsxw==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-d844dc688-9l6df (szn-email-smtpd/2.1.8) with ESMTPA
	id a126e8f8-7a95-4847-b672-e435ca3fd96d;
	Tue, 15 Dec 2026 21:49:25 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	loic.poulain@oss.qualcomm.com,
	a.bondar@8devices.com,
	felix@kaechele.ca,
	david@ixit.cz,
	Tomas Paukrt <tomaspaukrt@email.cz>
Subject: [PATCH ath-next v2 5/5] wifi: ath10k: usb: remove the experimental status
Date: Tue, 15 Dec 2026 21:48:26 +0100
Message-ID: <20261215204826.32040-6-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215204826.32040-1-tomaspaukrt@email.cz>
References: <20261215204826.32040-1-tomaspaukrt@email.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_124958_437025_D71E7581 
X-CRM114-Status: UNSURE (   9.50  )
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


