Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80937606A682
	for <ath10k@archiver.kernel.org>; Mon, 30 Nov 2026 14:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jZF2yb+2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IodvH2Rc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=b0CaCt65DGVvIwDn/0IqJqCPdcGBzdRr5AjzUi/j3SM=; b=jZF2yb+2yK1VWa
	bo2dbzZkFv9quEX0UIQaLmd3RGIIqw6qDkG1sNxOlYmh9TBnRPbX76T30G29u++G0J5Tj9sn1brNX
	J8gH/xIzMWpdc/amazaFg1NVyD2+8TGF8ZYDhsbuzqsCrTt+NJvMXYOQxKvClNgIpDvYCX3RLksWz
	mnABZBFj60EjvU50eU8YA7ZL7ta3XfKma5hicSsbH96BfYxxLFuJZVl4U0zTqsktFLbhWFdZQuksC
	oIN3H4IUeLmCjIrTBeh7/gaI33TW1blKVqAXiUmQXAjzhCecYB9NM7Sjsn2I3wEusDmEDqCZeaMw5
	szwUJH6ojtiXAPuN4wag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2n7-00000004yNb-2BFg;
	Mon, 30 Nov 2026 14:55:41 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2n4-00000004yJs-2sdU
	for ath10k@lists.infradead.org;
	Mon, 30 Nov 2026 14:55:39 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-492f0a1b685so7644556f8f.0
        for <ath10k@lists.infradead.org>; Mon, 30 Nov 2026 06:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796050537; x=1796655337; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b0CaCt65DGVvIwDn/0IqJqCPdcGBzdRr5AjzUi/j3SM=;
        b=IodvH2Rc7y32OB/WgNXsYbmMz3LrV9BZjxFxGmwt14eaj8SrzxQo5eRrlACHs27vFm
         JzUNBMxvFpEz/bPVNSmVNHA5/jBMf8yn+XQe2aQLTykcxo3+ITrQMUNvhrH0m9+Lu44W
         79TJGU7Q2nYN6o6x/bLzzGxN4rfTtM/rPE6ErjsFIBBYARaMMaUU0l2j27Iylcr+7GKS
         1xspKIpss75+og1yVVhfdTPxDtYK7/rYPSkdeuyiP9bRusS3BBkNzS+LKhk3uou3J2lv
         JE50vLu2NMUdyJiapvaXv43Z1UqRnFhS7+OnH/g4JnTOmmgcp1H8SiN0YJKAE5pPH6CA
         sWwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050537; x=1796655337;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b0CaCt65DGVvIwDn/0IqJqCPdcGBzdRr5AjzUi/j3SM=;
        b=nGFw6b3VVK+2nqbLnB0r8DEGkYRvJSl4IAxx4qGw8zY4RtclBohRjfvemCrBtin7ca
         iJPJfn6rO4OY3akLVSp3URrL6gRkWuCFqAh+fvUSDroP56wXfLQw4TQeZI+ALgGQkG1I
         4lN77wrwUSLFnHdX1MQuab3sbGhoj+PqoUJZAMCvJgNehxcPm4IMUphu74X2ftl+sVXU
         PBS2NKS4RxcgvD4EmOUXbmakVmfHn3uvPdLMVH2l2wIijJiCSZsZA4NVeCxbyfD0vL74
         /UtUhg6dujUeXD5IlCiIg+hWgc4IiZ2nM9TYFOPUOBRd8QWUwYgV8XTT8gAYdOH6YR0Y
         99Lw==
X-Gm-Message-State: APuU4Z/qJcTWE8pYNriRiYwKgRiubZvX761Hl2rqDL2CswAeX5wFzvL2
	5adodo84SCChabKZBeP4JhGoC8UTLKXDNGp6QKZcf5yNrkob7lbGmTuuk2cUgQ==
X-Gm-Gg: AZFdTZcFtMkSvjiOn41VBjsfomZSl256gxdR6Sk6XIX69jBYE59B39LtiblALdFrzrj
	RMj94l/Z8ePtfvjob/pSDW+hpxBEqDEnhEhzKsVJ7E94FWwPkBXLSZ/djAmvEh3DEPvZc7+E14C
	u0Bxc0P1OtHspoe7OyCMreBhfreAjUAmMB6T7cPHebKzRxMl2b4cUbus0TA196RAR8js7aJW9Nq
	L/1omxw1+BfP2+n/OR7VhFe1VqVn7l/eLBioZU4C07JuxE9QEDG5wZwugfieBlguoT5ATP4YdAg
	rLanJuKP8H5DEvryO3pY25EekReJE1onr9gVMJxxts4kYaUdGmvIu/gyQQAokFGnCPDOTxY4p9a
	3uajGniVkc1u17mM9fB0wmZhJIZIFTsP4mfqpbMRQoh6Yy90Z94Y+Uhx7+2MIfzWlqh2WuBWf8X
	qosbMxqIwbVzQvV5mz+uKandqxwHLeCNW+BxMs18u76rEDND/cwBur2p5KfKgLFgJgqiFITZxCr
	FwjtDaBEOcoNa3/dxawq+pzZgiSBUqdJdriBKNefWDN8d6BF3v80EgtCQdVwHeEVh/om/I07QP3
	IwqlHwERN5FfUNxzhV7gANH0ghOf6UxHghF5KOvWFJSvolKYGsDw6gIMBWHlO5I7r3tZVKPl08D
	6zqZfWcKWHTO4MU1fozjvFCVKho50neFSL0j7aI3ZRTn5CWBvnw==
X-Received: by 2002:a05:6000:290b:b0:4b7:8363:682 with SMTP id ffacd0b85a97d-4b7836306d3mr43036715f8f.16.1796050536474;
        Mon, 30 Nov 2026 06:55:36 -0800 (PST)
Received: from [127.0.1.1] (freebox.vlq16.iliad.fr. [213.36.7.13])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm65091355f8f.42.2026.11.30.06.55.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:55:36 -0800 (PST)
From: Nicolas Escande <nico.escande@gmail.com>
Date: Mon, 30 Nov 2026 15:55:05 +0100
Subject: [PATCH ath-next 2/2] wifi: ath10k: lower temperature read timeout
 value
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-ath10k-thermal-v1-2-e6c41c772b6c@gmail.com>
References: <20261130-ath10k-thermal-v1-0-e6c41c772b6c@gmail.com>
In-Reply-To: <20261130-ath10k-thermal-v1-0-e6c41c772b6c@gmail.com>
To: ath10k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, effeffe99@gmail.com
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_065538_749801_3DA1839C 
X-CRM114-Status: GOOD (  10.96  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ATH10K_THERMAL_SYNC_TIMEOUT_HZ is currently 5s. That is an awfully long
time to hold a lock. Some firmware never responds, and some only fails
sporadically. Tests showed an average read time of 90us to 200us on
QCA9984, QCA9888 and QCA9886. Set the timeout to 100ms. This is still
far above any nominal read time.

Tested-on: QCA9984 hw1.0 PCI 10.4-3.10-00047
Tested-on: QCA9888 hw2.0 PCI 10.4-3.10-00076

Signed-off-by: Nicolas Escande <nico.escande@gmail.com>
---
 drivers/net/wireless/ath/ath10k/thermal.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath10k/thermal.h b/drivers/net/wireless/ath/ath10k/thermal.h
index c25795307363..d80f1a77dd52 100644
--- a/drivers/net/wireless/ath/ath10k/thermal.h
+++ b/drivers/net/wireless/ath/ath10k/thermal.h
@@ -9,7 +9,7 @@
 #define ATH10K_QUIET_PERIOD_MIN         25
 #define ATH10K_QUIET_START_OFFSET       10
 #define ATH10K_HWMON_NAME_LEN           15
-#define ATH10K_THERMAL_SYNC_TIMEOUT_HZ (5 * HZ)
+#define ATH10K_THERMAL_SYNC_TIMEOUT_HZ msecs_to_jiffies(100)
 #define ATH10K_THERMAL_MAX_TIMEOUTS     3
 #define ATH10K_THERMAL_THROTTLE_MAX     100
 

-- 
2.56.1


