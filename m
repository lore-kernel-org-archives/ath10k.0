Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A122606A31F
	for <ath10k@archiver.kernel.org>; Tue, 15 Dec 2026 20:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HBLohtQV;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=GzMP0hf9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5uDSwkSzgNZlhS02HcU2opuwhjQooTvZItOZPv7MSz0=; b=HBLohtQVYErkBd
	DpIbmA9PEEzv5gSJQtKns5PrpT2IXlXEZLE5FR6fu/uMqELXQ9ypy3H3cOW0WCltWftsqSt0wW4ZI
	9HM06Zprj1ZcErdAK3FF7sCcwmmmuQqzwIgklKvWvdoXOKpKB4qsC8BXrjdy/b9y7JOIvn47Mjme1
	VMykqJ8UeDX2Q459nSCKN7iV6CKtuB5UIHvzE0kvWh2/lI5G+SdMgjmBYARSCBq4gfj/nJ4nhXI5p
	o6neZABV8eq/wwCippF6Y5W5VVXfHeo7C2iV3G6GLSonf3TbD537PAFBkIUsYZ/frUk2GeBWOyGB/
	xnUgHgl4+D4+DDJpdTjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZTE-0000000Bas9-06Dm;
	Tue, 15 Dec 2026 20:50:00 +0000
Received: from mxd-1-a11.seznam.cz ([2a02:598:128:8a00::1000:a11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZTA-0000000BapD-31Ww
	for ath10k@lists.infradead.org;
	Tue, 15 Dec 2026 20:49:58 +0000
Received: from email.seznam.cz
	by smtpc-mxd-5dbf88b787-cbvv8
	(smtpc-mxd-5dbf88b787-cbvv8 [2a02:598:128:8a00::1000:a11])
	id 40d2cc1bbe267eb1405c4203;
	Tue, 15 Dec 2026 21:49:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797367781; bh=5uDSwkSzgNZlhS02HcU2opuwhjQooTvZItOZPv7MSz0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=GzMP0hf9B6nMMmgmKST4HDdh6RSI/hkrJPuGZ7Zpx1EjFPw1nTt5KE4Cw/X3lXur8
	 uIO0n35j1zzzURdN/sjHaCXGoUEILpfV0fonIAjRmH7hKQuSRPTsTdd4AZaYwzQYxy
	 NykuUuBd4CFQAZ2OekoOZhdh6avrXK4dyuBt8cUna33R/x52fYNFunTL38bR+7x7ow
	 veoA4wJUQy4jfOh18zgxhSYvel/c4zExykptWRAaebNkI0xRLhEMAJi9ev/2KHhthx
	 lj/E+T/eYLZfNrCC4Jp4Nu0kaOugzw6wOSw9V9/5nKwtsLcahNUnJAYKhYi0R1b0bF
	 fEZh1B6DoKuDA==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-d844dc688-9l6df (szn-email-smtpd/2.1.8) with ESMTPA
	id 0c7cadf3-9b64-4e49-ac56-b49b9770f786;
	Tue, 15 Dec 2026 21:49:19 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	loic.poulain@oss.qualcomm.com,
	a.bondar@8devices.com,
	felix@kaechele.ca,
	david@ixit.cz,
	Tomas Paukrt <tomaspaukrt@email.cz>
Subject: [PATCH ath-next v2 2/5] wifi: ath10k: usb: set soft_unbind
Date: Tue, 15 Dec 2026 21:48:23 +0100
Message-ID: <20261215204826.32040-3-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215204826.32040-1-tomaspaukrt@email.cz>
References: <20261215204826.32040-1-tomaspaukrt@email.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_124956_924940_DBA38A21 
X-CRM114-Status: UNSURE (   7.30  )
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

The USB core disables the endpoints of an interface before it calls the
disconnect callback, unless the driver sets soft_unbind. ath10k still
sends WMI commands at that time, because mac80211 removes the interfaces
during the unregistration, and these commands fail when the driver is
unloaded:

  usb 1-1.1: failed to delete WMI vdev 0: -22
  usb 1-1.1: could not suspend target (-22)

Set soft_unbind to keep the endpoints enabled until the disconnect
callback returns.

Tested-on: QCA9377 hw1.1 USB 0.0.0.111
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
Reviewed-by: Andrey Bondar <a.bondar@8devices.com>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/usb.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath10k/usb.c b/drivers/net/wireless/ath/ath10k/usb.c
index 987d57a01ddf..c1ba30a1437d 100644
--- a/drivers/net/wireless/ath/ath10k/usb.c
+++ b/drivers/net/wireless/ath/ath10k/usb.c
@@ -1116,6 +1116,7 @@ static struct usb_driver ath10k_usb_driver = {
 	.disconnect = ath10k_usb_disconnect,
 	.id_table = ath10k_usb_ids,
 	.supports_autosuspend = true,
+	.soft_unbind = 1,
 	.disable_hub_initiated_lpm = 1,
 };
 
-- 
2.43.0


