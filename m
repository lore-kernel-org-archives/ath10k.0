Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B301606A31F
	for <ath10k@archiver.kernel.org>; Thu, 31 Dec 2026 09:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MxtBLDAs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYoUczpq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r8UMv2+sVAnSz+20blpMJLjW3RngZZrv2eNmbncX1SE=; b=MxtBLDAsyblMXjBYmyntiyoRXm
	I6vJEwtnWdltEgIjA8Qexea6hVSev1Got90lZ1IvLcvquRryhissuD3HcQzNW91qypNqBYa2A8iUC
	qSrMe7WQUEaulOWjBwOn1MfGW9JMGRFR1drTP3BIzYlG9xHp8gXeMLPzBXashdWMHdiYJkjjXl99q
	dlUGKjV0J9og28Q1d34kA8lwNkB4ze1//iVLOsN36WD1kuuqYA7xi0VXmSK9esXwil9Is+CMQfFKy
	5jDEFGmgcIL+374SzZXke1f7eVjkCgfQQkg8Qk8x7irAVLQe8TGqGyoUae1/oZiaRgdH8z8elFkwo
	9qgeceLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCWY-0000000776H-0IyK;
	Thu, 31 Dec 2026 09:32:42 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCWU-0000000775d-2k0L
	for ath10k@lists.infradead.org;
	Thu, 31 Dec 2026 09:32:41 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6d695597f12so5996900a12.2
        for <ath10k@lists.infradead.org>; Thu, 31 Dec 2026 01:32:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709556; x=1799314356; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r8UMv2+sVAnSz+20blpMJLjW3RngZZrv2eNmbncX1SE=;
        b=JYoUczpqkpMOleKQcjWz/eH1eJCicNr3ZpCBOR9pBBYaPxi1GBzxRr9ufihKZNoXPw
         pVoGbHzgJNGq3l4lvmFlJaqoMHn8m4D5Y86K94G4NNchf4zxYXCEhPXnfhtnkIm41/wS
         +AJETrKMJahxDDo/k5ARyf943vhRQraAYTJdpRjc/lXLOtAAkNSUINrGoWrLJ1fXhPtE
         OdRTE3DNqVbzpbXhhxwF09UEbO3ZpgR+rgwE/yyxRT5Pa2esfFbsAYWjzw6N01XVVRjJ
         5p7JK4zh5phx4GW8dxsEJhGA7+i6VuogkhQf5JMXbjD+h1nfLC9atIAr40TeuWIaezAK
         OY6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709556; x=1799314356;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r8UMv2+sVAnSz+20blpMJLjW3RngZZrv2eNmbncX1SE=;
        b=2j4IgW/dnKGhz0CAJ570qNN7g8+TVbMwla+1ARIXWER8rUXBB+fINpsEeKyhiukavy
         AD3MAZ/bhL8f4CXOOCPyhsHle4DvrZeTBIYoxFkdAalonPTtbKdfRwcrRfzx/sAWE+Xn
         PDUaoqnqcDtHiqEAEKU0eq3CPAiU53bhcE1pH7PFbV64piUpXKYEvMcnTDfnu3bsyLDY
         DbOc0sm1WqDWOydkd+mrWlGv685UDiaB3oDhFUDJEUA4iGME+JKiaurPxsw4gO4qKoFc
         rHkN5F/pOpoe/hdiB8PqVUgDgivXN4mGJ8BVQVS68xMhNgx6GR4d73hdUe3P7vqjmJZ7
         l2Cg==
X-Forwarded-Encrypted: i=1; AL+hErG0wd5VqC7IV7xcGi+cuFQJNuh/Wq7R/jTeoi7634w26tl8eYHFHp7c5cTkoVX8tmb0OZQ+owg=@lists.infradead.org
X-Gm-Message-State: AB4q+uE6SmN7ja5m4X9HpJL+vrG8NdBuQEKuyfL8BG/yOziNk+xPqR4p
	GnoBzOPwvqO9dBInsbVl6UAiedX+iIuddRegnGlCq1D6e7YXvMGHsWq8
X-Gm-Gg: AZFdTZc8G/j+x55iJZlNltIZTeABJmye2YEchCxWv6I1xLGyyj0XUv3KOa0xyixC0Yk
	8F0okvNJRg+RSKel3EkJJylrMYFGQ6ONWSschnxP8EX8Tninxj+BKhmH3e4KkJ6bG0nDYbDHssJ
	pfTusZyWviwLxcYimGXFLmcEzqM+ywKkBGwEmzYflKdEOo/jky6bVv+7bJDIQVsrH2bEWODKUcZ
	ynCJekiWDj9mxOln2v8ouIJ8hHvItInzBRFg0zeCNS3MN5LS4r7ZPrRtxTkMyWeUmp4DmaB705P
	usX+QdHYZq5hcRe5q3+Ob8pHqrfNipsk/lfQ1yD0eqijfNOrsoBcrYk+IdWaJg7/0Gy6ifwsgMm
	zaCqOed1wd83UNrIj5vqUm1NSuAFxlwkanNIlaoyHmif6O8Tr/Nvk1tItsxUPVAFjjiUrssBAQV
	cit6HzfGiZ7a8xjgatDiEIml0AzoVPsHAtkgpoeGmPPsNI81K2Stpk5K+ksICPcPUg/AYMO+a8k
	Q19K5SLP2J55QEDisfcTpnWrG1XLcISXHhFmCsFEdHXkUZEfEPr4obooaBoqMsI6bwdyy7VP/mW
	YIrZnmxDnKWFrkxJr27Co/r986rEpxu+X/VwOcr9CN2xjAEYQYg+iMnoDn3M383OI3g12WI=
X-Received: by 2002:a05:6402:c710:20b0:6d6:ff4a:4c86 with SMTP id 4fb4d7f45d1cf-6d6ff4a501cmr6452525a12.3.1798709556135;
        Thu, 31 Dec 2026 01:32:36 -0800 (PST)
Received: from desktop-e5kmkj3.localnet ([64.226.75.86])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a5f1sm9749869a12.1.2026.12.31.01.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:32:34 -0800 (PST)
From: Mikalai Kaliaha <nikolaikolyago@gmail.com>
To: "Nagashima, Shunsuke" <shunsuke@nagashi.ma>
Cc: David Heidelberg <david@ixit.cz>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Conn O'Griofa <connogriofa@gmail.com>, Jeff Johnson <jjohnson@kernel.org>,
 linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
 linux-kernel@vger.kernel.org, Fabricio Akio <fabricioakio@gmail.com>,
 Tawheed Makhdoomi <_@tawheed.cc>
Subject: Re: [PATCH ath-next 1/3] wifi: ath10k: set the PMF peer flag on WCN3990
Date: Thu, 31 Dec 2026 12:32:32 +0300
Message-ID: <L5ANHUJkShiidG9TQSFMoQ@gmail.com>
In-Reply-To: <CACB3TC+oTHLdNW8W+1Snh3Ct4Z9S87SDYW3q92uz=EratJQ3FA@mail.gmail.com>
References: <20261016-ath10k-series-v1-send-v1-0-c847697b3558@nagashi.ma>
 <58d5c13e-3892-4042-99cc-ec7bc9f18452@ixit.cz>
 <CACB3TC+oTHLdNW8W+1Snh3Ct4Z9S87SDYW3q92uz=EratJQ3FA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_013238_771754_1A00E106 
X-CRM114-Status: UNSURE (   6.79  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thursday, December 10, 2026 you wrote:
> With that, the file with
> the bit has run on 01387, c10-00459 and HL.3.2.0.c8.

Hi Shunsuke,

One more result for the shared WCN3990/hw1.0/firmware-5.bin on a
Xiaomi Pad 5 (nabu, Snapdragon 860, ath10k_snoc). This is a different
WLAN.HL build from the ones in your December 10 report.

Fedora 45, kernel 7.4.0-krjy
qmi fw_version 0x320f048c fw_build_timestamp 2021-07-30 10:14
fw_build_id QC_IMAGE_VERSION_STRING=WLAN.HL.3.2.0-01164-QCAHLSWMTPLZ-1.424057.3

With the stock file (crc32 b3d4b790), iw showed MFP enabled and an
RX rate of 780 Mbit/s on 5 GHz, VHT80, two streams. The AP reported
6 Mbit/s for the station. A speed test gave about 30 Mbit/s.

I changed only bit 12 of the features IE in a copy of the stock
60-byte metadata file and loaded that override after a reboot.
The resulting file matches yours (md5 7218bcced78fedb354472ea6c6510539).
The driver now reports:

  features wowlan,mfp,mgmt-tx-by-reference,non-bmi crc32 eda01cc5

The AP now reports 780 Mbit/s and a speed test to a local server
reached 560 Mbit/s. These are observations from one tablet, without
a controlled same-server benchmark or repeated reconnect tests.
The radio firmware and board data were unchanged.

Codex assisted with the metadata change and drafting this report.
I ran the tests on the tablet.




