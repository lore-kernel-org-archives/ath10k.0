Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F93606A31A
	for <ath10k@archiver.kernel.org>; Wed, 23 Dec 2026 16:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p1ZvRKwj;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=gVNQmjVa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5uDSwkSzgNZlhS02HcU2opuwhjQooTvZItOZPv7MSz0=; b=p1ZvRKwjXJTAhf
	PL+8z8zXK35dS4+4/7XPNNij6yC3cdQibI/w58gyTTMehJiFw78s4HcJs5qXdM0B1tZGiLm51v3zD
	6nfr+CqIgDSTCt8OU+5IulJ+UYcURN5H6tKiIT0AvLYo0qT9KWl/lj0sFbaOADQI01HYmz4leSQZr
	QN7teAb0KQ5/TwYBsG88xYWF5RYXuCN4sNBhf1YADb3LoCdzbzPDC81lLx6G+PcCe6tJ3ZMPIu9R4
	bl/u2yV1ShcugsaKLF3L4DqO/XhdxubNDuX9ZiJW27yVrUAJch/HZXBH4bMEWjJdY0AhmieqRyyXr
	3rh8EJ8OUIVLBtk312gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOuW-0000000Dm24-2Xi0;
	Wed, 23 Dec 2026 16:09:52 +0000
Received: from mxd-3-711.seznam.cz ([2a02:598:96:8a00::1200:711])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOuT-0000000Dm0r-1alo
	for ath10k@lists.infradead.org;
	Wed, 23 Dec 2026 16:09:51 +0000
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-lzmf6
	(smtpc-mxd-64cc55b57b-lzmf6 [2a02:598:96:8a00::1200:711])
	id 38354e9dc6c1fc3738bbc085;
	Wed, 23 Dec 2026 17:09:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798042155; bh=5uDSwkSzgNZlhS02HcU2opuwhjQooTvZItOZPv7MSz0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=gVNQmjVaP7wuObpb7tCkn8rvdLZNi+0hRWukLvrgeh+50pUosfx32Z/ylw/Rm5Sxt
	 JGO3BUfNWeOv4IuL6uJIuhhotBg+fv7rPFGlAQHRd733bit1oXOBiG270+14lyzDQ/
	 ZUYOgHYNnrWZyER4dwSOKk+EAWEJ8YbFD+2aQL1yvawY73uoi6R4AA+JnxrO4OX/yQ
	 BeIbDBsCPJSySeNUn33er8Q6Thr3Psd2XP5qBfEPLnUq732MU5skOurWz+Y4NUNx0R
	 z/8tMJnAngw6GhtSbebj6jR1aERSptwzqtb1eCGkR/96wZZkp7Dvckp8o6lT6hEjsW
	 5/0oEigH81qpg==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-k67kg (szn-email-smtpd/2.1.9) with ESMTPSA
	id 0b878811-6165-43d3-9b50-0705de9ccafc;
	Wed, 23 Dec 2026 17:09:12 +0100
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
Subject: [PATCH ath-next v3 2/5] wifi: ath10k: usb: set soft_unbind
Date: Wed, 23 Dec 2026 17:08:31 +0100
Message-ID: <20261223160835.23435-3-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223160835.23435-1-tomaspaukrt@email.cz>
References: <20261223160835.23435-1-tomaspaukrt@email.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_080949_815171_E0CCAC54 
X-CRM114-Status: UNSURE (   7.46  )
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


