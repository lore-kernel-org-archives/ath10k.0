Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA7E606A329
	for <ath10k@archiver.kernel.org>; Mon, 30 Nov 2026 14:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OBTqyqY5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oBzjfgTs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rRJdlFNq5LdS7IGnvQ7iMWK0KnSTmvVu16qGtmg4FjA=; b=OBTqyqY59XWUIXR9cRZ2hDxXnO
	ZQW3sasoESy4NGlqgV1IfQGSHfat6TvX7TdpXQR1eRVR3jd9QRsz1AK6DgcztwqoywmJNApa8VoGu
	C5ZSXZUTB9wuheJAQasPEB1bpeqZZKRA25nLtukoK9E9YsHWJ5v3vZ5EdZH1v3SsEo3FQoi83O5AX
	xQ0ejeKS99WxcdwGZYuepzFBcw072QYekprM86YXNTzbpg+570QZTJ+MxVs+sPAIrkXRa/cWKHDep
	zoltvPhV5W9DD2SmVpRWTWng3z8HsVVqQgkzEO2qDTV0L8lVpDpi8dN751T0ENm49WLH6ZFw1RBmM
	z/Wy9eZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2n7-00000004yO3-2nAs;
	Mon, 30 Nov 2026 14:55:41 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2n4-00000004yJl-1rHp
	for ath10k@lists.infradead.org;
	Mon, 30 Nov 2026 14:55:39 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so6744495f8f.2
        for <ath10k@lists.infradead.org>; Mon, 30 Nov 2026 06:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796050536; x=1796655336; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rRJdlFNq5LdS7IGnvQ7iMWK0KnSTmvVu16qGtmg4FjA=;
        b=oBzjfgTsNXs3z4kSmYbsjgMr/hBaKxBA3OgP0g9xngFAjY4NER+hbTKGQbi7m4eZQI
         Lve7bbTlv7bXFCFhQlhnkG+3SDjGXXBJ0yRMNzwW6aB/qSrpqG8dNyoogC1HVLJbWku3
         YTxCxs1KG1P17IVE3MRmv0WgNTIPCfNL0NyMKyq2Vx6k7937CehGYla/lu22GMzf9riF
         8nU6X+lOWp4er4gVy4LPjtFnmeV2mFeFgMqYCVn+5mCkNhISBmjIzPTcPn+ljrL6Whxa
         ndbWTcC7hCTjksDUeBTKgps+lXtfsoLwy3Hj3ozfJFfr+5PXhBwdNFUeWbvwwW0uR1Lg
         sZ1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050536; x=1796655336;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rRJdlFNq5LdS7IGnvQ7iMWK0KnSTmvVu16qGtmg4FjA=;
        b=uJwVA3GnnfyKtq78EDYg1osS77njeBBEIk2ixy7WY7Z7Owj3tjwn/qe0tRVT6a7dpb
         WDGCJfKoBAWJEXx8EE2tSYOn85NTLuv6b+AvqLHa/0V86FI3sbUdfp/p/RlpvyU3lnVi
         pY6r4tupc9AmPc2j71GTsC7X6MDDtmq+payPQT5NSQ2Z9pqdS+dh+c/8QyWxG2wjx5OQ
         7QefiyCdsphUYqV7yjJKXRm6g6Y0trfrn5dnX3fWlm35ZEhjs9Xg5Krbe1Wd31H99H9k
         bfYkd6M+i0hftyHNLv0S/LxCyRxFqAwLc8nNL87qXGaOTHBqDM3LE2a37cQ1OP3MchEa
         ziFA==
X-Gm-Message-State: APuU4Z+55Eg99FcOi/kPQap4hpFd7aW77B/xBYya9aae8EECtdj0zN//
	+mqYSB4RPWqyD5kT3jhoLKO4l6tynXqEQzzXPf8ayk4eBuQ/zIwgg8lC8fwQrw==
X-Gm-Gg: AZFdTZe4Qb0OBCjHfwcuIBitvVbH6rLVzQF/JN6DtAdlOR/sEjnZtNjvSCIEEqgmcwG
	r3W1yv/jXdNOzt/Ze6+Mw/9U/N1EsWxAnYta/ZEXe/vdJOMdaRI077zbr1YMRKV2erAZUVbYQij
	beBdwHPr/haXE4cc0U3G94QJky4Duv+bWwW0uR7RxgAPPxTNX17tzn0COZ+RGUwHm4dWfm75Tym
	wXkj2JkER+j/QnjSrLD4lSL0Q0l3IXESokEJQv26UNcqGohaRRBBcla01T5iQ8QO45JClYVA7ss
	v6wC12fM7qYjOXs9tDT+YWpulMlX5VyTNKdRb1btd8CXKdtg6vDa4hZaD4cb9fCdnq5RJHZOXXu
	EesUZPy788GSwA2ozxyPop1BBKFYgIpbLBCgUx0WcYjLPy1XW1N/PTwa81/RrV9jqDf4EELVl3A
	HGTLA4pQ+IAA2nJ6agXQ5fFOg92wfFXJcTe9ztB+Y7N+zfsjSfROQO2B3g9mzH1XFWvg3WzqYsM
	BLmAGQRkiKDpgTzjnYhclXRr2Echwrz7QOIrmh91Xvlg9jbKHOwydqI56KgaT1yh5hQGhRqhxxy
	4D8yjUfw4hg2hci4yOeDNuVPF6wUtf9HZetJ6v1jKj1xmHLSytswJgrEZHEi6leDOonxSPLhJJw
	jvyCUTyV/gJ7+iHmw2fvuskfYA7L2y5ldlGuXEm1oyx90eamlbeg=
X-Received: by 2002:a05:6000:420b:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4abb2ce47d7mr66885298f8f.28.1796050535743;
        Mon, 30 Nov 2026 06:55:35 -0800 (PST)
Received: from [127.0.1.1] (freebox.vlq16.iliad.fr. [213.36.7.13])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm65091355f8f.42.2026.11.30.06.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:55:35 -0800 (PST)
From: Nicolas Escande <nico.escande@gmail.com>
Subject: [PATCH ath-next 0/2] wifi: ath10k: thermal temp reading
 modifications
Date: Mon, 30 Nov 2026 15:55:03 +0100
Message-Id: <20261130-ath10k-thermal-v1-0-e6c41c772b6c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QrCMBAEf6Xsswe5gG3xV8SHND2bqxoliVIo/
 XejfRx2Z1ZkSSoZp2ZFko9mfcYKfGjgg4uTkI6VYY1tmbkjVwKbG5Ug6eHuxN2xtbY33gwjqvR
 KctXlHzyjfinKUnDZl/weZvHl18O2fQFwuuhSfAAAAA==
X-Change-ID: 20261117-ath10k-thermal-17562280c0bd
To: ath10k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, effeffe99@gmail.com
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_065538_501670_0F3B130C 
X-CRM114-Status: GOOD (  11.11  )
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

A few things that were discussed on the mailing list following a previous
patch by Filippo Falezza. See [0]

First we disable temperature reading if the firmware fails to read the
temperature the first 3 tries. In that case we return EOPNOTSUPP early.

Second we lower the temperature read timeout to a more sensible value of
100ms (successful read completes in around 200us leaving some margin).

Filippo, if you could try it on your offending hardware that would be great.

Jeff/Loic, the patch subject targets ath-next but the code is based on
ath-current (because it has both the original code from Filippo and the
revert while ath-next does not have the revert)

[0] https://lore.kernel.org/linux-wireless/20261027-ath10k-temperature-v2-1-0793e80d73bc@gmail.com/

Signed-off-by: Nicolas Escande <nico.escande@gmail.com>
---
Nicolas Escande (2):
      wifi: ath10k: disable thermal reads on unresponsive firmware
      wifi: ath10k: lower temperature read timeout value

 drivers/net/wireless/ath/ath10k/thermal.c | 10 ++++++++++
 drivers/net/wireless/ath/ath10k/thermal.h |  4 +++-
 2 files changed, 13 insertions(+), 1 deletion(-)
---
base-commit: 88d371012c3e5154ad091504c70e9453a1a2bf1e
change-id: 20261117-ath10k-thermal-17562280c0bd

Best regards,
--  
Nicolas Escande <nico.escande@gmail.com>


