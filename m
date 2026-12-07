Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808AC606A31F
	for <ath10k@archiver.kernel.org>; Mon,  7 Dec 2026 16:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SyhWDMHT;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=YbbrqpUz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:Message-ID:Date:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=f+tlVvW0k7yu/gxEM38gzljNvoVC6TwsjQBGvPkw6BI=; b=SyhWDMHTVnH2WW6vtW4lODr7DR
	nDwq4yVDEE6eVc9D+7/qPQCdQcvUC0HEhO//zOH0kOCCyJLlT6JxQkiZ/YFhqRcn2J36LHWwX8B7I
	3EtP4y2lea19psyRAH6CzI6jEyblS2AQWx0NOOsxBq8sg2QbTYM4/trtYAcSw8F09ouyZBcqr4wbT
	3vEWl0x83krH6f+Yk9TW9OhbrfYdzi5dGbNPKZY6Cs4JMfuQ1h1RcUQxSZh4Y5W3tAizo1WilXitn
	f1jdKcgWBcnPCdhRs5KvPyibz0Dy14Qw4OE7i+slr7ZrHgq9y9+Id7AXX51+L9w6HAQcsSX6ZZLTA
	p1G9OtOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xab8m-00000006KvF-3SMI;
	Mon, 07 Dec 2026 16:00:36 +0000
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xab8i-00000006KuE-2ZPy
	for ath10k@lists.infradead.org;
	Mon, 07 Dec 2026 16:00:34 +0000
Received: by mail-pg1-x532.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so488384a12.1
        for <ath10k@lists.infradead.org>; Mon, 07 Dec 2026 08:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796659231; x=1797264031; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :message-id:date:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=f+tlVvW0k7yu/gxEM38gzljNvoVC6TwsjQBGvPkw6BI=;
        b=YbbrqpUzArLKhiggnQykxMlNVpwQJ6O3yMALk+yzqmYS3jNOIWE7Gk+Qi9W2K0IvM5
         +ues1Jd5cpfVjp8SM5G3DLWGj37BfVTAXWwkjdaGuSyJgqB9EFkWMDHMaQykgqdg3nqB
         hOzBCBXoL7ihxJIbTtZB0ACdL4VUdc2oXWhtg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659231; x=1797264031;
        h=content-transfer-encoding:content-type:mime-version:subject
         :message-id:date:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f+tlVvW0k7yu/gxEM38gzljNvoVC6TwsjQBGvPkw6BI=;
        b=pIjPBTjBBTDyR31MmQ7V1fOOj7PTWXMubrhfoV5XQFhk/E+hyRvW1Lrl4CyzjD/s+v
         p3JYiAfdazPe+Ya2OTS0hC0vdwR/31tRZXRpU04YteVJtGJfKGoPFgH2JXPTco3r/86a
         NWMnW0yQkJ8lqYX2Beco9WoSBDDVpfOR3KhuuRJH0vhRwGmLkNtgedjliFk3BbbiQCeg
         esxuU56L1c6lbsxi3WDjfPINumCJjmdnluXeEr/6KMyVKroU1bIfpoWv7Ma9pYKpCNcG
         Y+trfXlfPVTlJDPhe2xOIsaliqozkCJcpGSZKgAOzXTFfEA/rM5QZZCUXQKcFNOj8U+B
         Qr5w==
X-Forwarded-Encrypted: i=1; AL+hErHgi2+fOOuEY28DdSnmuJuq3d+91WL/ardqrxrBL99pc5xUKHTMd5oJizXRLonoHVbvNs8JqZY=@lists.infradead.org
X-Gm-Message-State: AB4q+uGZqgfWWDI2H2I51MlPIrmTapYjua9tCROoANWw1Rwo29LMOYpG
	I1uGHhbhmIDIlLA06C1kqddayvfwoE/DthEscvmyRKLSOi6/d44xrxt8L5me1pJ+B9U=
X-Gm-Gg: AZFdTZeGBQCYk/lunDrYkVoyv2gzEksmlb8zU2Qd/8sRTAM6d3A0egfOWfiZGTkDmJj
	CX6n+x+YWkNVibnbvF5eiKzSoroVogDAo4HBp5g+dghNq70BO86+5Jt7CT9qgp7BRO6RwG7jLwT
	0snrABUbFZSiYDm8x3H3q9ScQRxQDSGwwrARfvVEiJIzsUZYW1mmWXXPUXex+Nr8LykiJf8TKiS
	YzldcXFMlRo2dyFklItUo0Jh08mS/PBhWq/wgsHrjHuiIJJ5HqMpxNieBwJOoeoaF5YDZ89Zivn
	g95KuDPXdm8JUwYDSJwihTc6zI/HMROhsGZiOSUz1z4fTxO2ip8EikOBwdJEmBngPivvTnjHyOH
	ClJ3IYo9GQrlomRMk1zVAnPfbO7NnVf+uaDkxD1kqN2BBgKD9KKjK4/kwa1dXsDbpd8RN5Q9Aok
	fTjP9pMzKUJWVAd0YK7ToeRAKZKZszXujs5879w3t+q3qfy4JKXjZW0GPXVcDiAIUJ5jCzbXcjZ
	Q4uUjw2o6MNaVA7T5P5+Rsvz4lnqCrKP8HRWtNstZvl7oJc+WhZYJf+DsDuCTFaay71s+k=
X-Received: by 2002:a17:90b:50:b0:3b3:ba43:54bf with SMTP id 98e67ed59e1d1-3b5e060527bmr9514786a91.27.1796659230894;
        Mon, 07 Dec 2026 08:00:30 -0800 (PST)
Received: from localhost (c-71-236-167-169.hsd1.or.comcast.net. [71.236.167.169])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e298b5518esm1477331b3a.5.2026.12.07.08.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:00:30 -0800 (PST)
From: Linus Torvalds <torvalds@linux-foundation.org>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless <linux-wireless@vger.kernel.org>, ath10k@lists.infradead.org
Date: Mon, 7 Dec 2026 08:00:27 -0800
Message-ID: <gmail-patch-mxdgikns.j83zarqvktvr@linux-foundation.org>
Subject: [PATCH] ath10: set 'hw_restart_disconnect' for qca6174 hw3.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_080032_769599_DBF800D1 
X-CRM114-Status: GOOD (  20.23  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 17 Nov 2026 08:23:51 -0800
Subject: [PATCH] ath10: set 'hw_restart_disconnect' for qca6174 hw3.2

I suspect all the ath10 cases should set this flag (or the test for it
in ath10k_reconfig_complete() should just be deleted), but this is the
only hardware I can actually test.

I've been running this on my old Dell XPS 13 for most of a month now,
and for the first time in the years I've had this laptop, the wireless
no longer needs a manual restart every once in a while when the firmware
goes tits up.

What apparently happens is that the firmware restart resets a wifi mac
sequence number, and as a result the AP will no longer talk to the
machine because the sequence number has jumped to the past.  End result:
everything _looks_ fine after the firmware restart, but no actual
traffic goes through.

[ See also commits 2c3fc50591ff ("ath10k: Trigger sta disconnect on
  hardware restart") and 75bd32f5ce94 ("wifi: ath10k: Trigger STA
  disconnect after reconfig complete on hardware restart").

  I'm just parroting that first commit message, I don't actually know
  anything about how the ath10 hardware restart works or how the AP
  sequence numbers affect the time of day.

  Somebody who knows the driver better should decide if this whole
  restart should be made unconditional for all ath10 versions or whether
  the list of entries that set the restart flag should be extended, or
  whether it really is just a couple of special cases ... ]

Cc: Jeff Johnson <jjohnson@kernel.org>
Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
---

Note: I've now committed this directly after running it on my laptop
for the last three+ weeks, because it really does make a very
noticeable difference - even if it migth take a day or two for the
firmware problem to trigger.

I'm Cc'ing Jeff and the lists mainly because of that whole "Somebody
who knows the driver better ..." issue: I do suspect that this whole
restart shouldn't be conditional at all, because I see nothing that
makes me believe this is limited to the particular chip my XPS 13
happens to have. 

But I don't know the driver, and this particular case is the only
one I can actually test, so ...

Comments?

 drivers/net/wireless/ath/ath10k/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index 7c2939cbde5f..286eeaa0854c 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -388,7 +388,7 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.tx_stats_over_pktlog = false,
 		.supports_peer_stats_info = true,
 		.dynamic_sar_support = true,
-		.hw_restart_disconnect = false,
+		.hw_restart_disconnect = true,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = true,
-- 
2.56.0.313.g975a75ca90

