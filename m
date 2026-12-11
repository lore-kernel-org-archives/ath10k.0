Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A13B606A31A
	for <ath10k@archiver.kernel.org>; Fri, 11 Dec 2026 06:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WgLLVXp0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zGFfOD3s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sonAfdxNyP+8cMwh8Y1I2aUBfSJNd63uwlDtmflGQu4=; b=WgLLVXp0pKshjY
	MSM4l1+ergMvqE5xjCyWLlLFk3+UQdmbXss4cIH+SdUyH8pcPQP04nhMcxW/l7IiQUAHPGqWk1hMy
	5hMKzqSLXk246OXD+nKWu5ZnTnjwY/DMk+P3FnP9d+i+X9iaiG3lFcoXn6JBsijpeqkeOsp2wZb3W
	1fO+QyCg/L0vh31i9vwlDUbDtoSEZft47Jo4xUeC3Jv0XYWVQ+tpsC2z2eKrfwkjZ8zBgEhxnw89/
	ex30FpP4goYuw7B3LN3A/BfZ8QL24EVISyly6+CBKQD0rQGs89N4GjmeWgbyFQOrs86kA1a2j6LnF
	yp9FBxghJLyZ8TXjzlBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtmk-0000000HN8r-2jS1;
	Fri, 11 Dec 2026 06:07:14 +0000
Received: from mail-lf1-x133.google.com ([2a00:1450:4864:20::133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtmh-0000000HN83-45r0
	for ath10k@lists.infradead.org;
	Fri, 11 Dec 2026 06:07:13 +0000
Received: by mail-lf1-x133.google.com with SMTP id 2adb3069b0e04-5c37939f91fso219044e87.0
        for <ath10k@lists.infradead.org>; Thu, 10 Dec 2026 22:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969229; x=1797574029; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sonAfdxNyP+8cMwh8Y1I2aUBfSJNd63uwlDtmflGQu4=;
        b=zGFfOD3sEMln3S5uK84VXjgt7/1r1DMcdyzHAQT817AeuOS4PGcY1Np0RXMFjKSun2
         mw9HeKVF7ULmPuCvYvfWFt6riDPlGhS8o2OZAxkTAxEJnhLomU62am9IoKlfs1WCK9OP
         VRAQecnCg7jICkriDEm+ZhEf/x1Qy3KAcQbHyQh1ry0AK1KQsyk3KrbvJ9AeivtGwVni
         a35cY5C2EPOg36C+DWeXzFqdT0zl+vSOP662LuDrIT/tkkluIS+922KXqM4Js24uUR1Q
         3JXiqnlTYOsTmUpMi/C/I1FBIV4hb+PNXHG9J/QYu1ykpTiFIFSkiBDjKS9ElpeTKsB0
         jRTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969229; x=1797574029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sonAfdxNyP+8cMwh8Y1I2aUBfSJNd63uwlDtmflGQu4=;
        b=i0jmfaZSMsssACreRuYGKl4kQtA4Cg1wvp/qnErbOTOiK8uKXr8al/qpr0+S0u/p/K
         RusWjFfjJXXaPOL/2ZgTdKWHIZuMj0XWqjUk/HIWPpT3H3+QfPZA4IKBNdO3rLAGo6aC
         xnZAW4OuaRoV1NOGrVUNS7Dmb2Va9wc4b/b4Nfe5CGGlCeeVeBrySD+4AnZUEs/2gC3V
         VBKUDvlITR6rYqlCP78Lx+6HnSiIghG4Tq74GbI/2ZLyNv50PGbQix2GN86PiWHuec3p
         Z5Tg5kEZa81KTedGMQRkk4s1v7F/c+2DdrrbcPLGzaacNQ2UyP19lt4gxDL171qzCO2O
         rUKw==
X-Forwarded-Encrypted: i=1; AL+hErHi2UNOveEBaI+UyOHprkM7obod2vwSc+yLBLIhbBKFu/2X2iLiAne82G46Sd5KAUliMbPtLrk=@lists.infradead.org
X-Gm-Message-State: AB4q+uFyDzIJmX7kZM21yCe2XjWW04R1SbH/a2kcfWjbMsBhFdrcIqVb
	ilPLiD21baS1HjjMr5p4A1FM0VYtGYU/jLsB6Zagxvik2UWGZHM1Jl03
X-Gm-Gg: AZFdTZcepuR3PPzw0qxQpAcIGwGIV6FMfga8b8YZpDoSdHM25NApmz5Mo6PZ0EGmbaR
	sLx4C23THwNL+wstmppoTxoGtgQ1egApv7zH/Om01hWegwst4A8IgHGv+/NM02P54SqVw7l4YJe
	OBWZ0F4uy0iT9Z877IHS5kX3AvUynj4O2LFbIhsRCi46Qau1egH34eQMDXQZfNUhDhqjy0CLl9t
	ZVyvdiXxwtYt+RLdfrXWfjez64TgB9SYTVhltiu0aQmmRxO4GbQuB40uoYQMLtu4EYm+U8PsWG5
	f2nTpHBY3uO6UwIi5bzoJyymIRY/X97TM6DYNFyctFK9dlNDbHQpSxMdAMzHHCykMRo0KlUaBvi
	zDQNW/4hkCV2T8iNygpT87jbXCsXLn9e6Hw7rv9GMHgNL9cM60x9UqERT+HJ2uirGwQCI0oR13x
	7qZyiRnWRJwa46Q2doCK3yTFIJ3UtCnN1FXcmcDiX9Y/2z/rBsXnrVxlyO1l7fu5NZPCBzYIE61
	59v2yveTPtpHhgr18a9dCjqsSoQMNy1nk63BqPDCuPitRtwGcslxobdHI3gYth92kJDV5u0prP7
	0Y5phlG1gBQY+gFgRQ9vD1kUdU3S//164aawcI8eYUllJlqlYOnXyWgDwM33BkZhr5HUhyd6uW3
	Zr8dz07ZxrrL+dTLouKYk7+7q85Q=
X-Received: by 2002:a05:6512:3d26:b0:5c3:98ac:329f with SMTP id 2adb3069b0e04-5c50a84ad1bmr81665e87.0.1796969229086;
        Thu, 10 Dec 2026 22:07:09 -0800 (PST)
Received: from tach01.nordicsemi.no ([2401:4900:1cb2:5f93:bc34:bad0:720:371a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a674e1sm335317e87.81.2026.12.10.22.07.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:07:07 -0800 (PST)
From: Chaitanya Tata <chaitanya.mgit@gmail.com>
To: Florian Maurer <fmaurer@disroot.org>
Cc: Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Johannes Berg <johannes@sipsolutions.net>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	ath10k@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH ath-next] wifi: ath10k: disconnect stations on every firmware restart
Date: Fri, 11 Dec 2026 11:36:55 +0530
Message-ID: <20261211060655.2098288-1-chaitanya.mgit@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210113649.3085487-1-fmaurer@disroot.org>
References: <20261210113649.3085487-1-fmaurer@disroot.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_220712_031535_648ECEC6 
X-CRM114-Status: GOOD (  14.26  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Florian Maurer wrote:
> I tested it on an Aruba AP-325 as a client of an ath11k AP, with ath10k
> from backports 6.18.55 on OpenWrt.
[...]
> Clients already connected to that AP still stall until they reconnect,
> with and without the patch. With ath10k-ct I saw the same for OWE
> clients of an AP and on mesh links (open and SAE). That is a separate
> issue, but it may be worth handling AP and mesh interfaces after a
> restart as well.

Thanks a lot for testing on hardware, and for the runs without the
patch. The stall on open links too fits the sequence number half: no
PN there, so it is the clients' reorder windows discarding the
restarted SNs.

The AP and mesh case is the same bug in the other direction: the AP's
firmware restarts its transmit SNs and PNs, and every associated STA
or mesh peer discards the downlink as old or replayed. It can't reuse
this fix as is, since ieee80211_hw_restart_disconnect() is station
only (it WARNs on any other vif type).

Before writing anything, which direction would you accept?

 1. mac80211: after a restart, let the driver ask for every station
    on an AP or mesh vif to be dropped, with a Deauthentication frame
    and a cfg80211 notification so hostapd/wpa_supplicant see it.
    Clients then reconnect, like the station side does now.

 2. ath10k only: restore state instead of dropping it. Tear down and
    renegotiate the TX block-ack sessions so the peers move their
    windows, and pass a TX PN above the last one used when the keys
    are reinstalled. The second part needs the host to know (or
    safely overestimate) the firmware's last PN, which I don't think
    it can today.

Option 1 is blunt but works for every driver whose firmware owns
these counters, and I'm happy to send an RFC for it.

Thanks,
Chaitanya

