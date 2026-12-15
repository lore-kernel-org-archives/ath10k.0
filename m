Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF47F606A31D
	for <ath10k@archiver.kernel.org>; Tue, 15 Dec 2026 10:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UmGNgTbR;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C26Kb46i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FBeEA4Wu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TFvdBBRTvHCNk4N9dWna0iMZVULGeU4humqqK9Dr5hs=; b=UmGNgTbRDjWNSw
	AL3vTiLE1x3q+qo7t9C3q6eaVPYLTk+aikYCLI91CoLswuCZq8XlsBzhzyIxB4+A05JqCK4ZMYBn3
	Cz2ormw+dZE6ZXhFpzDAELcKqyUMV5AQMo27R/Xs/wiwObNUUUMxNc+dIVKuVSJ026+2s+SsCjmms
	huwgTUVVGFuIycR4ny5ueO5seHbHps5+02j/FhKSM89EWwlA6RLclA+DDAMOX9pJA0MJkE7zaEQR+
	P6WyqtnZW5aD9yc/hiUw7+sjIDGhWsKV3aHoodBBFbd4XMrLkTNtir9ymYXU1nEM0Yb3xR2Nrw5ui
	CPxk4L/3YEVoM3GIstKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ3J-0000000AF3R-0DLL;
	Tue, 15 Dec 2026 10:46:37 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ3G-0000000AF17-1a68
	for ath10k@lists.infradead.org;
	Tue, 15 Dec 2026 10:46:35 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA2b9h1465256
	for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 10:46:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TFvdBBRTvHCNk4N9dWna0iMZVULGeU4humqqK9Dr5hs=; b=C26Kb46i6aeBJI7f
	HCKyUvwggEEf/CzUuP4hvE5EsUVSs598XEY9wV/YerHM2w8niE+HA0ZTodjqqw1X
	wk+CRXYWwtQlqIvhl6IrqKVJjO9uNP1XlNo39ssNBCAMc4BzG5RE8C88OnVsoapN
	+gr/u2LkAuwwx2i4GjE4smmUAXTNrVjOjgJV2SsiqIppkJXrZpsmJBPCEIDpe0CK
	pp8uEXuNGsomj2t2GtSI7APRjXTUU3+RmOL+neH33Xrje7AWlg1wG/HXCpFZPIpI
	B4GJj8GnRlZWdJUyU7scVSQem2ofayVHiHaGS9XGKBiljhaBMYY1js1mswuIaXre
	rLxiPw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41f73-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 10:46:33 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f20addba1so114638085a.1
        for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 02:46:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797331592; cv=none;
        d=google.com; s=arc-20260327;
        b=FwuPgP/7GWaQwnXScqCyJu7L4FLFBj/sZOB6EQ8JHixx6nFZnXwhk7h/i2BCbP7o34
         LY6lCcKuxKrVaD6XqneewQjnmTQ1GMPZlCPzxdje7NSjY5sPFs+bSjvkqufUY0UpVAL3
         puzsRag99W0uS8sZZ+3xAl+6V3UZarjbbroJrGr3Jtz3YbzUoUn8u+btuPP1ANTjYH1w
         W5g9XMKRpEs1QtTLY2zzxYI/P2fla+AVINZXFeDVutGxkGlpNd9tslo6fari2VdEskAa
         /3crd9ceIn2rbMv8sljQiHjGYnqWaDk/RpbRwFSIZ99666ev5MriDatR5BTtE5+Py5eW
         Woig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TFvdBBRTvHCNk4N9dWna0iMZVULGeU4humqqK9Dr5hs=;
        fh=SsRZZBOKRVR8bhm4c0OhFw/0gT7EMDmrx7JJlm7PpOk=;
        b=dD+l29HIxbdEWsOij6mD871kcTuC8R9f/V29AsOk8Qqv8LIukgvxggS3ZxJm+7PZQ5
         0kmAdslOfQ9IXvb1DAKHo9OyERBLkn9jP72Z4oJorp3jQyWibGP5ysvK+XbPIWkUgY8E
         1rsihnafRUxv4gxvLGlX3z4KEKy8ze3m7zt++uz1PkErHOvU8jy/R8J9Zz80GLmwlwYc
         nneVqN0yH4ZwwMf20VRJzeritNOFb2qXNWEpn6xUXwP40UjEUejCi86/FXPvSTarIdbl
         lqP/9/tNVdIu0UGUFVZYkKizJfgVxeriJ5+WLsehqxtRvoqNYFvKijzOcpFC+xToG8VK
         Unow==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331592; x=1797936392; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TFvdBBRTvHCNk4N9dWna0iMZVULGeU4humqqK9Dr5hs=;
        b=FBeEA4Wua0MGio87+zpyq0KpATw20QiQ6A+5gkS7e2Rjqdehrb0Y5NUYth9yFTWWJK
         OXOdDXQd/a1VdiJXfjUFpPCvInl9ZT/tJL26+IqOvsm6gV5E0iXVQ2nIhwu416kBRgNC
         RExK/5XZlmu+w0yEp7Ex7JvKw7gKHZPAMYCvikliasSak+DrSPC3zi1Ie18Oob+8L2Ja
         IQBigIzq3Avw0QQWHW9M6LlyADSdPl6OKiGnbYWcNYkMGyhk3b9I7z2teEb8m+dUdSg0
         zBYevlKM1m1MyW6eKsJuyMp3XBDv7l2axh/ojX7nVyZZP/OI8yiHIjzoZkKsE2U8lFtE
         t7/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331592; x=1797936392;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFvdBBRTvHCNk4N9dWna0iMZVULGeU4humqqK9Dr5hs=;
        b=DfLDP2rgCQubxzNSOnGmnL4Jh73HQ50YduUZcBoGazMxVHKEtkjHEkMJ08hdTbvaWg
         UJP6zwXvxJfDyaj98iUiPMBQSyfIg+9a8+6H6OQ0mPxRCUiztT4EvbxoQItrwFBK0qHJ
         haRV4r/cPalRyy3JMy40f59IRiBuhsuAvRC5p3S4X15vuNgfjx1sWVE0M2J1Photvkqw
         GcqVCJpBEA7r9kZQQzVZd5/fx+yh5tgvbFBsmgVNuvo/CW050XEK5ZmOiOQkNVOqODUK
         YJKXYVp9PzfooxoShYTn6rKafipcARqn2AVSRe9BKvqhBCJ63SwuyJrGIHqCB5GIBgUR
         xjWw==
X-Forwarded-Encrypted: i=1; AL+hErGNTn/Gyt8XdJiujm/1OUz1Rv1vNs57W5kqvM5RcpCNx7oDyDdhIao6pSsEoT9sgCCNRzhC+cI=@lists.infradead.org
X-Gm-Message-State: AB4q+uFFmDYTF99ecqltl0pzPi41puhU2k8yGfXcSRhi4vq/G2UazZjB
	xTZ2np5lMlAYdCoASiilUPQ25zNtMu3XfxPkHjabTNja0JGapNODVrLLD/jp2hmBRWhtS16rjpY
	dA9WWB00JVrJWcYjrnUCVrg4NQRBvyUUU/fOXb1cwPR1S/B5aGsB8musX8M14tdZ8mv5Cqnx4J5
	W7bHkH2T0bbmg8kmJQCKEvjB2x4GI331s8jIjs+4wWgmPSMgLaGg95
X-Gm-Gg: AZFdTZdO2MvT3I7bSJHsWIlkpH10njDqVe1THykruJw/nNVyYJMBYAd0++ypJ3ncGdT
	TP+i9G9mQ23y0f+lI2d8TyOIEE0/64xkeZ5m3jMSBKwFU/q0USNJSVwO3iw1zSwWYJjxXMshBWB
	SqRjSmdXLzHrRl04p4zoUfssKylZSiuTBKKxxusxZr6/LBuhFltN65PdFzOfw44NiBrquWexiK6
	UlLOimP8Xw9xIVl1Yoehf/skalFGrNwmghygTExYRZadMXta+ndmoDKzLOHNfINXMV5qobCPFr4
	1YE3syqW4Z6oK+vqHk7tiUH3ZwloyKTd3dRMF4c=
X-Received: by 2002:a05:620a:3181:b0:94a:d2a3:8cbc with SMTP id af79cd13be357-94b003547e2mr1929269885a.71.1797331592357;
        Tue, 15 Dec 2026 02:46:32 -0800 (PST)
X-Received: by 2002:a05:620a:3181:b0:94a:d2a3:8cbc with SMTP id
 af79cd13be357-94b003547e2mr1929266185a.71.1797331591928; Tue, 15 Dec 2026
 02:46:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261114090737.64348-1-tomaspaukrt@email.cz> <20261114090737.64348-7-tomaspaukrt@email.cz>
In-Reply-To: <20261114090737.64348-7-tomaspaukrt@email.cz>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:46:20 +0100
X-Gm-Features: Aa3M54p6emXW_IL_gdZ4-_00KKi8nixHBmquwBrutHVbpJceXtm8dKd_pwmCcP4
Message-ID: <CAFEp6-0kPoyg2HJvAC+td9bO266NYFP=kLeSCBvvvLztU69VLQ@mail.gmail.com>
Subject: Re: [PATCH ath-next 6/6] wifi: ath10k: usb: remove the experimental status
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b211a89 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8 a=JirwKAUZC0CI7pKXUxsA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: WbffT5e-FCmHoyRnqmUkohJ8b1CB-qg4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX35EoFu6O6iEX
 q0H53GI2DrozXThrnusFWzrPHOJSjex1ifMlJ+dfBXv/+/fOqyE5ruvTmOE6T9xeXXLu1sKRFZ3
 dO+cfRSgyHGgXJfSFIoauVyK/cEMfxp0BSZqvKhsL4iOb8JI5yAi/sEHH69BWj6Z4d3GcueJ9WJ
 zgyABgM/Ky/97hZ8CTyXsfrevxKAY5Zk7DQKZLI5Mv8OTK5V+ha4WBgVkK6NgZnW3zFkoKTTBMN
 5a8rwClHr947hKuhpOkwH/7S18XB+CitlgqN8cf3YhYPGz0uT7WE6QMiv5GpJBcPJhi9Q+0MjNN
 hx+Oysw7R1Ldb9r5BlvVTS+0mjY+BFOKOeR2XVEVJqhft08F5dFPub2HrJyqxbn9oZyK17yxMDa
 aXYpPjlvJhmwZcyB+Z9clxw6QTnYeIpaADJ2yGUdsaCNm++44sCQoGRLGtvljYi7Mb+qcSVP1Tl
 nSu7+14kKMD9uNCKdeg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX4B6+O8ZPuMLH
 5MFqJM8NyOwJDK4Wz+OO2kwjb2CLUKnvBHELZrVGm2yKkVGB3opTqgQhWucJCUD6RHMsVneQ6pO
 neEcID0wZVzw2IlOhcsPqawJCRfEI6M=
X-Proofpoint-GUID: WbffT5e-FCmHoyRnqmUkohJ8b1CB-qg4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024634_436848_6986A637 
X-CRM114-Status: GOOD (  20.85  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 14, 2026 at 10:09=E2=80=AFAM Tomas Paukrt <tomaspaukrt@email.cz=
> wrote:
>
> The USB support is functional now. A QCA9377 USB device can be probed,
> started, stopped, unloaded and connected to a protected network, so
> remove the warning that tells the user not to expect anything to work
> and the experimental status from the Kconfig entry.
>
> Tested-on: QCA9377 hw1.1 USB 0.0.0.111
> Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/Kconfig | 5 ++---
>  drivers/net/wireless/ath/ath10k/usb.c   | 3 ---
>  2 files changed, 2 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/Kconfig b/drivers/net/wirele=
ss/ath/ath10k/Kconfig
> index efb9f022d8c6..a727cd73ec09 100644
> --- a/drivers/net/wireless/ath/ath10k/Kconfig
> +++ b/drivers/net/wireless/ath/ath10k/Kconfig
> @@ -34,11 +34,10 @@ config ATH10K_SDIO
>           This module adds support for SDIO/MMC bus.
>
>  config ATH10K_USB
> -       tristate "Atheros ath10k USB support (EXPERIMENTAL)"
> +       tristate "Atheros ath10k USB support"
>         depends on ATH10K && USB
>         help
> -         This module adds experimental support for USB bus. Currently
> -         work in progress and will not fully work.
> +         This module adds support for USB bus.
>
>  config ATH10K_SNOC
>         tristate "Qualcomm ath10k SNOC support"
> diff --git a/drivers/net/wireless/ath/ath10k/usb.c b/drivers/net/wireless=
/ath/ath10k/usb.c
> index 9804ea0ffacb..e23d87c84069 100644
> --- a/drivers/net/wireless/ath/ath10k/usb.c
> +++ b/drivers/net/wireless/ath/ath10k/usb.c
> @@ -1081,9 +1081,6 @@ static int ath10k_usb_probe(struct usb_interface *i=
nterface,
>                 goto err_usb_destroy;
>         }
>
> -       /* TODO: remove this once USB support is fully implemented */
> -       ath10k_warn(ar, "Warning: ath10k USB support is incomplete, don't=
 expect anything to work!\n");
> -
>         return 0;
>
>  err_usb_destroy:
> --
> 2.43.0
>
>

