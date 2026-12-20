Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E4A606A325
	for <ath10k@archiver.kernel.org>; Sun, 20 Dec 2026 15:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fkAZBcMS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIj+7UNN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:MIME-Version:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/205SWMHlTGd8RiHodG92BciTesYZn6S40oJK/LSOIM=; b=fkAZBcMSHTLQ4xs0xtkfZ7qrUx
	I7nl8UI5+ih8fAldJV2440H8rzdUV8noOrHZ7LmJSi24RMiXucx0uP3G9weOmguUfiDQ4DXtS0FVF
	LVDLyRnwXZ/HNZFnz0Xr24TN9b21MExH1Skl/B3WuY+3Sx2yQwD1ln6xPJ3C24qprGqSiVC+zfWrd
	jvMlimV4LpT9XYzRT/NEhYs0TM0XzsM76S96+p5Mo92uUSMxzw0aZSA4UdblULhwjmSGMISThQ7t9
	zN37pMBzUIYb4sDJgAbWcwSYwrMCXsKU4VddNqd4fGIn4ZSloamzjJuXanFmeDfZEdBj3xKtTT4Te
	STi8eGvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIX7-00000006Q1e-2YWM;
	Sun, 20 Dec 2026 15:09:09 +0000
Received: from mail-ua1-x931.google.com ([2607:f8b0:4864:20::931])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIX4-00000006Q0i-3o8A
	for ath10k@lists.infradead.org;
	Sun, 20 Dec 2026 15:09:08 +0000
Received: by mail-ua1-x931.google.com with SMTP id a1e0cc1a2514c-9a18c0f51e1so1715836241.2
        for <ath10k@lists.infradead.org>; Sun, 20 Dec 2026 07:09:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797779345; cv=none;
        d=google.com; s=arc-20260327;
        b=AYRAo0D3NElcSAAn79iJ85lHj5n5ZDeFuu34ZCInOdIah3j07l1yS6MKo2JN2GGHib
         Mb0Uu+V5CKTtZNE4HEijSfLOXBBpIQ9kB6CcqjRlUeDxHy0QTobpykWXof3pSPSf28Pu
         2CUpCiVKh/+/yn/5mGwbifSab5aqJ7JXHrvAfRuv0R3G4rlEFylR7tLbmng4PbwlC1Ws
         4Pa1YNAmPlnYexZesUy2CjuReGiZTsnhzDkScojYwF0lNJQP34Dp0g2Rg4vXBlav7+Bx
         hKpJzmNcrSccNeqGQVQB0BreI8S6Gkex/rIGu69nGwYn9sYW1ggPcD7MpxMr6GWRt/er
         k42A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=/205SWMHlTGd8RiHodG92BciTesYZn6S40oJK/LSOIM=;
        fh=yaEmr2g+p54PdtpB5cafa6avqWLInuAav6na2iivvX4=;
        b=q6NRHBKF1pJYcPw1Qv0fAlaaZeCHNTsjETTIEOCcNmptfI+WL/z9KDwP/AdzUkm1e0
         u7cxNo2St8m1h2bcGKKlTb7Sf6CBVWFpxLT/D/8rxTsubLqUL6hVJPITYidGNlrXaMYz
         38AlB8aJkxiRyDMSEZ7e1PdHpgOXXet/rINdZfPA0xWTsYzMlqTmyn4l0EYmN/BleMBt
         h/FR0XGxgqcN9SF6tgbfnDORLRavZj1tTx3g2hnuojuPpej7N1sQo2WxgFUcbRg/4ujC
         cZvdZ/D+rNgKIAexi5G9SIHEI1kNsxUHF+eXceELzdg8cW9hCgHScY+xi6Tg93fGhFSv
         K2iA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797779345; x=1798384145; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/205SWMHlTGd8RiHodG92BciTesYZn6S40oJK/LSOIM=;
        b=GIj+7UNNYfNMSwHXeP3I5f8wxD5xks9RcnPwwOZ57Ml0uGvTikjIDEdnHktfL9UfKb
         /vfe8kCzwzqVuY/FKa0VZOLajOVijkXsGkl21TmGCriV5cKNHWxHSqllp/Bw9MD5J5P3
         2bo+XeEokoXt6XZX3pIB2TaVdbAVt3XpFIDevWr322P1GPTs4xb1/G1WiByvQll+HuW1
         ZrPx2H0jNiap3Tz7hEQW8UxbOF104OzouMrQckEYMTq4Uj5xyeBI+LyUrqMDkbS0lOVp
         qe7U59Y6ZSbn413XYpXJfbrMli+kNwCNa65F0iNoSI+9ArMzt+DoqhK2AJ2BaPdIgFaG
         7/pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797779345; x=1798384145;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/205SWMHlTGd8RiHodG92BciTesYZn6S40oJK/LSOIM=;
        b=0tYaOrycSdMNWerKN/6o8ipC0ol5N4GjRs8sWsacLTvZXvuayuU64l2Y8ajn6mpLqk
         KwRoFf1WmKsj0hHPxsjBdvybdAZ7Grp+1TnJw1i7kcVJsRA+12jSdahXmgp5kcFthh84
         EjJT3pc1KjMqlBR41S8kbvTMKu4iRMjTLO3bERay7lL6qjoXlzA8OUyY6wjA3ILDiMt5
         mcI76mUzEbjmpRYLCOC5Yf75mK+HQz7FLGTcbkcEKJly0VJ8CYU0AdkUT+YyE6GjkJk6
         1lzMtdJxcrFxy54BBis3pwuJv3OBegHFngtJo+emIWbwzilNhK+fTvzX2moXAZ3i9+vx
         xB/w==
X-Gm-Message-State: AB4q+uEnjHnlsveNllQZnuKFxIFKuqlq+Li5ivGfxc4TL6rBwyp8Rh2B
	Tey3t6smSD/6ksraW2xG49fycXRKrLmm/mkVmTseFNj13oSlRCHHunFccOs6XdeH8C5cc047uDP
	uZUUHyXqSdmkehWwG/l34hvaGdT0Dnu7IGw==
X-Gm-Gg: AZFdTZc1xzACyep5aKNcn06DPOsGShY9CVeikrPz5ZBpcPLWpetvQJGi1rGbZ2USGda
	E6gSqFHS6nwKBlqqpLLqb7RJ4w3p1t/hSI+sKfA1E2oNZp7Pyai4MlgFBcE2kOyHMzgreSVHoic
	y49tmr5/4bhL2av0j3rgdfKvWMkuhmKT4YWo4bOg9IGLAOQ0BuJY/SCOQQyka0DgMwlx4vJlMNp
	Nw5qI8URwW6BK3BUtkyZipMfpnh8FvIfABXoX0gMXH89+XfULq9w0t66qiLxYYAg7BI/36Y2LJo
	qwOXqM/aDa+sB/2zzfGiLkD+vujKP7B2kXSFzRR4rvhOTOr45/JmuwDBYxiZEusnGxp9nF8WEnX
	70kt47L+H1OooBoC8zDsShFAlMDrP+rksa+QkqgyqFl+E7IKY5XZ1z3CrHg==
X-Received: by 2002:a05:6102:8658:20b0:7dd:7bc2:cffc with SMTP id
 ada2fe7eead31-7dd908a2dfamr851247137.7.1797779345224; Sun, 20 Dec 2026
 07:09:05 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 20 Dec 2026 10:09:04 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?Q?=C5=81ukasz_Budzynowski?= <lbudzynowski@gmail.com>
Date: Sun, 20 Dec 2026 10:09:04 -0500
X-Gm-Features: Aa3M54poS1037EAw_RiUiM4jsfMxLddKPGeuLqsl3StFmQfHN7_YcOQPHA7g-gQ
Message-ID: <CALmxZEMKtR-A467EU2dzYODt7hkij4Sd2t0Z8En=LsJZFsoedQ@mail.gmail.com>
Subject: Re: ath10k: QCA6174 hw3.2 DMAR write fault on RX of 802.11k Beacon
 Request (fw WLAN.RM.4.4.1-00309)
To: herrwaldo@gmail.com
Cc: ath10k@lists.infradead.org, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bad-Reply: 'Re:' in Subject but no References or In-Reply-To headers
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_070906_979647_A818273C 
X-CRM114-Status: UNSURE (   2.48  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for documenting this issue.

We investigated similar Intel IOMMU DMA write faults affecting the
QCA6174 hw3.2 on Ubuntu 26.10, kernel 7.3.0-15 (firmware
WLAN.RM.4.4.1-00309-).

Our experiments identified a correlation between these faults and
protected outgoing HTT management frame transmission. We developed an
experimental workaround using isolated, bidirectionally mapped DMA
buffers.

Repeated reconnection tests and subsequent operation (over three hours
of current-boot filtered logs on the same laptop) showed no matching
DMAR faults, while WPA3, PMF and IOMMU protection remained enabled.
One peer-stats timeout was recorded at startup.

We have published the patch, diagnostic experiments, reproducible
build instructions, performance measurements and rollback procedures:
https://github.com/lbudzynowski/ath10k-qca6174-dma-fix/tree/999e9d083819976=
c85dde390cfae199e08db1a88

Detailed evidence:
https://github.com/lbudzynowski/ath10k-qca6174-dma-fix/blob/999e9d083819976=
c85dde390cfae199e08db1a88/evidence/followup-review.md

Independent CI confirmed successful compilation and on-disk rollback
in a container, not hardware. This is a local experimental workaround,
not a proposed production fix. We have not established that the
trigger or underlying cause is identical to either earlier report, nor
that DMA quiescence is guaranteed during reset failure.

This follow-up relates to both reports:
- James Prestwood, "DMA write/fault when 802.11w is enabled" (23 May
2025): https://www.mail-archive.com/ath10k@lists.infradead.org/msg17088.htm=
l
- Tom Janssens, "ath10k: QCA6174 hw3.2 DMAR write fault on RX of
802.11k Beacon Request (fw WLAN.RM.4.4.1-00309)" (22 September 2026):
https://lore-kernel.gnuweeb.org/linux-wireless/CAAsBusP02gPx6=3Di6rYqGr71xk=
UuCzpkG9ujE=3DDfuG2Y9qmPfXQ@mail.gmail.com/

Further hardware validation and maintainer feedback would be greatly
appreciated.

Best regards,
=C5=81ukasz Budzynowski & Athena (AI-assisted research)

