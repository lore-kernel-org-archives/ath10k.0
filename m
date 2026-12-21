Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D2F606A337
	for <ath10k@archiver.kernel.org>; Mon, 21 Dec 2026 11:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KJpKM8hU;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WItS1SGF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QauoTX7x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2OHplrgZ+P7Aa7gQU96DXGwU9+4PaIYE4pYeralxRZM=; b=KJpKM8hUAWYysD
	LVw9uF3GMHGzHFDhWJo0SynWgc0e9v0mlu2ayJ9r09GhOSKk5ohi4ONt5Bh53ald4meewXfAwB7KA
	kQqU1uNSE94xok8kOuDZ/yck/3Sp+Yiz8KhczitxZdwpulLl0iYshVh59QE8LmdvrXTYCENuGCgbe
	VqKTQH74Yo4j+Krpc/CDkHY1ed1A9sdN6bn4k3oJODhkvAEcDzwL6+IcmMjT54v92L1hVsct3Gf13
	GGOOuU7qnGM39j3+/rnFn6E73XVvuW3kZTCBYC/zxjhcag3ZfxNzinlyVj4w9BpUTZZsC5H2uin71
	si9odE1gjJtnwgjIPxaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbpZ-00000007rhc-2bUX;
	Mon, 21 Dec 2026 11:45:29 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbpX-00000007rgu-3hie
	for ath10k@lists.infradead.org;
	Mon, 21 Dec 2026 11:45:29 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVP4G1036929
	for <ath10k@lists.infradead.org>; Mon, 21 Dec 2026 11:45:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2OHplrgZ+P7Aa7gQU96DXGwU9+4PaIYE4pYeralxRZM=; b=WItS1SGFTrBzwYKf
	7Nsd0HaBlqMXfVeH65u/GAQrTpBps2bUdJKYVztqRj/iHX8FP3G6jH7cBAS+af/H
	Ekea+mGVnqyfOpaFIK9qlW4qrfu7SLV1x4Ed6vP50pzGSnH4VfXx/FBMbpabHkEK
	x3xINYOypLllkB6LcL6sz/6e9EHJbI2FoxPiwSEsSgUEZPAw6JkdCYPt1xrnwURQ
	DiEkTvgoBMXQ2NVGjPl0EYFICjSbsM6btyKfxtW3k4h5OubzbvOCqvaEvv618L1n
	gbS7jawx+gOI51BZqkKPcneFXUZ0phggAVXux3TP+DW8QYVxheBAMRvIqFxKjAdL
	yIx2xA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rh1k6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Mon, 21 Dec 2026 11:45:26 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b574438300so5697287a91.3
        for <ath10k@lists.infradead.org>; Mon, 21 Dec 2026 03:45:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797853526; x=1798458326; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2OHplrgZ+P7Aa7gQU96DXGwU9+4PaIYE4pYeralxRZM=;
        b=QauoTX7xBZ+ga2MxMBCQlvR+jYjwUrWI2caLIfpxXqViEyapRV1frFbJCfCi4tP7xI
         /LuRQjP5rjLKWaBGZyT3rkIkhHalcT5scGl6xU0V+5/pXPHRxnp5vhRVb0ORUiVMlzxZ
         thMYATOe5oMll95iK5YYhYRJvepVAYE7OYwbOn4M3TncfjTHf8eWOE7Q1IpoPAqjkrtk
         dtUJnnB5XZPcreLLL5/mnlNPiSh/jGf9hsv4rvU7qRneU/DZhF7OS9TZpmIl1LNHM707
         pSE9M0udO16kXdTJxGFDiuNMN/R1AGZvHrzb2lbTw1JxiAyx6Lj6cETEZsuTvnLId/Mi
         jLig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853526; x=1798458326;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2OHplrgZ+P7Aa7gQU96DXGwU9+4PaIYE4pYeralxRZM=;
        b=UxJCF0HDUQVRmVrOfDV/rGtH4zXuqy+Wr0OFAG0t+2bbCKie4zIDUiHIW9ITd/SuVc
         UdF7vnZGrSs+AAA5qYe5EJRRednvF7eKGgfEY8A+Sxm5RZOVoRTyachMATsC8ewgMKVv
         tKd0+M5IZuH/Zl8XQLhQMYKSxTfmG8N9sVc2UhQILQBT+mFvT4F0PD/dEmVFAIDWN48b
         c2VC+upH8piJeiAHSFCjTX3GLIkhDG7Ke/MNb4qI1O6B/QxN83s8gOAII/ifku4cKIt3
         w34jhrPXdPmIROUg0LNkHsCLUluQSTwZUZlaiGmxRiu/khnnNUfrNbK/O9/WAWb+aNVZ
         lsiA==
X-Gm-Message-State: AB4q+uGyRGYWGAvJhS9YQ86wjsfTTEyfGZ6IvTeKnSfyR63nKyNfl3TA
	npl9qCyvy7F2tlM3CUhVfuAxZstHP3a8tf3f+OnC70mHV6gNSfVwIFkskRKSJMNA0RizvWV2Jhx
	4DhgZPCF9mElreAFnpyz9gqs8OMjvUbf+4OHftI9S0tAMhJ/aQEF6tkPGJ5gIc67FhRKrn9dS0M
	r23A==
X-Gm-Gg: AZFdTZemF5+8DUeL7UzRRrIuJwBiwWacb64hNW6v5tevKAG2M7/AUF1e7K79bpoqwuy
	6YSDMWXz9JZONLZkFyP/Q/W2cies75y528nQwINvffALcZFPxQL3rBkihQgw7pRAXS79/mLACbe
	Cy41UYEJt4qN5GYa6g2ggHRedz6ZosY6B9XXraILtMbiiG3uOYct0O/gIKXQ9bPRsrOWbfaFq6e
	33WIkjCG4/ED9NcMS84lvAS+YN/T5uPLnOXmvR+Fs2VXaPvMZA27YTObdsvZERWogWU74G58BY4
	+VMqyDt6CnjY2+raXDetjMadR+Rr2jFTM8LAuGJHEzbmCWY5Oe79B81XsBA2BITbtxDvQjTfDxo
	v1UX2qciOuqX+OWB/2RAyh/Jvc4hBZMAkfGM82K4Sx2niP9Kn5qGjaciZJgyPL1KiS7OcrLA3zT
	UDRG6J98nXFu7bOGPenaOpPLD9hoJcvLTsO5lW+h8=
X-Received: by 2002:a17:90b:5805:b0:3b5:c6b9:7de6 with SMTP id 98e67ed59e1d1-3b9b3d74ee3mr5284869a91.51.1797853525981;
        Mon, 21 Dec 2026 03:45:25 -0800 (PST)
X-Received: by 2002:a17:90b:5805:b0:3b5:c6b9:7de6 with SMTP id 98e67ed59e1d1-3b9b3d74ee3mr5284850a91.51.1797853525457;
        Mon, 21 Dec 2026 03:45:25 -0800 (PST)
Received: from [10.133.33.187] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a9a72c6dsm11895098a91.11.2026.12.21.03.45.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:45:25 -0800 (PST)
Message-ID: <dd1a9dde-7af9-43db-ba1d-c87a981a2fb9@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 19:45:22 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: ath10k: QCA6174 hw3.2 DMAR write fault on RX of 802.11k Beacon
 Request (fw WLAN.RM.4.4.1-00309)
To: =?UTF-8?Q?=C5=81ukasz_Budzynowski?= <lbudzynowski@gmail.com>,
        herrwaldo@gmail.com
Cc: ath10k@lists.infradead.org, linux-wireless@vger.kernel.org
References: <CALmxZEMKtR-A467EU2dzYODt7hkij4Sd2t0Z8En=LsJZFsoedQ@mail.gmail.com>
Content-Language: en-US
From: Kang Yang <kang.yang@oss.qualcomm.com>
In-Reply-To: <CALmxZEMKtR-A467EU2dzYODt7hkij4Sd2t0Z8En=LsJZFsoedQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX4CpDpq6T+AF7
 7wjXM6LTGGlNx9tOrqTIaGKFqVwerYtBWvTNkaMUSbYd2+ZVCJ0FAv9PeDF2zrB1v5i1K+0dszE
 K9QOysZMJuu39zKfOBiLokB7Ia1JHraAGuxbtqmsbVzDoQT+28bVWDWJA42RfDuh1pmG1iG++pD
 ceEfOB9hU6epKV2BeXcrSE8Pt6ddL+eDj2zzdz3XGr/Gl3k7gG1a6XlTVOqFqXKPYDzudsaQ8Ct
 ofmgPeLodO3ky4szAtZNru6KBVrmXxRI33LekE6zIdThn8tkzcRqJb2k5J2tBglwJuZ7mBTZRmf
 OzzHO5jOcUFfioX19Ee1rU6a/uBSHzORlZm4WT3cCTdKODg4l2UcPt1wb+Ke4hoN3q3ejvKkrTv
 voNjCiC/yMBI+kbDsGVZo8xZbFrrxxu/3MgLJRCqJP8O6rsro9akSHMnX5jwIgwU0J8C7G8QzJD
 JzTK5StndzRrn+CLzzw==
X-Proofpoint-GUID: 0hPazxw3ukL5YW5VeTRm0BAImRFI-2WF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfXwPQ240Lssh1+
 VVX43TQ34Lqx+EhArpfHnoCDBmSEuhFZNjxoM9Z2Ebt0onbjNfs8XYWtpRkAEvZ41K57un0p8tW
 mloP5JWFf6wcaRrboxaLyD3tjJWdQYY=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b291156 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=NEAV23lmAAAA:8 a=vliRpCxjAAAA:20 a=Vt2AcnKqAAAA:8 a=JfrnYn6hAAAA:8
 a=vF7HM7XGAAAA:8 a=pGLkceISAAAA:8 a=ycB9A3lDSo1CAwkvFmwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=v10HlyRyNeVhbzM4Lqgd:22
 a=1CNFftbPRP8L7MoqJWF3:22 a=bNn2QJc11pDkoTYzAKk6:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: 0hPazxw3ukL5YW5VeTRm0BAImRFI-2WF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210029
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_034527_925105_3EFBC961 
X-CRM114-Status: GOOD (  16.19  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/20/2026 11:09 PM, Łukasz Budzynowski wrote:
> Thank you for documenting this issue.
> 
> We investigated similar Intel IOMMU DMA write faults affecting the
> QCA6174 hw3.2 on Ubuntu 26.10, kernel 7.3.0-15 (firmware
> WLAN.RM.4.4.1-00309-).
> 
> Our experiments identified a correlation between these faults and
> protected outgoing HTT management frame transmission. We developed an
> experimental workaround using isolated, bidirectionally mapped DMA
> buffers.
> 
> Repeated reconnection tests and subsequent operation (over three hours
> of current-boot filtered logs on the same laptop) showed no matching
> DMAR faults, while WPA3, PMF and IOMMU protection remained enabled.
> One peer-stats timeout was recorded at startup.
> 
> We have published the patch, diagnostic experiments, reproducible
> build instructions, performance measurements and rollback procedures:
> https://github.com/lbudzynowski/ath10k-qca6174-dma-fix/tree/999e9d083819976c85dde390cfae199e08db1a88
> 
> Detailed evidence:
> https://github.com/lbudzynowski/ath10k-qca6174-dma-fix/blob/999e9d083819976c85dde390cfae199e08db1a88/evidence/followup-review.md
> 
> Independent CI confirmed successful compilation and on-disk rollback
> in a container, not hardware. This is a local experimental workaround,
> not a proposed production fix. We have not established that the
> trigger or underlying cause is identical to either earlier report, nor
> that DMA quiescence is guaranteed during reset failure.
> 
> This follow-up relates to both reports:
> - James Prestwood, "DMA write/fault when 802.11w is enabled" (23 May
> 2025): https://www.mail-archive.com/ath10k@lists.infradead.org/msg17088.html
> - Tom Janssens, "ath10k: QCA6174 hw3.2 DMAR write fault on RX of
> 802.11k Beacon Request (fw WLAN.RM.4.4.1-00309)" (22 September 2026):
> https://lore-kernel.gnuweeb.org/linux-wireless/CAAsBusP02gPx6=i6rYqGr71xkUuCzpkG9ujE=DfuG2Y9qmPfXQ@mail.gmail.com/
> 
> Further hardware validation and maintainer feedback would be greatly
> appreciated.
> 


Hi Łukasz,

Thanks for the reproduction and evidence — useful independent corroboration.

I'm sending a fix to the ath10k list with a different approach: map the 
skb DMA_BIDIRECTIONAL in the PMF-protected mgmt TX paths, instead of a 
bounce page. It fixes the IOMMU permission directly, covers all three TX 
paths, and has no per-frame alloc/memcpy. Verified on QCA6174 hw3.2 + 
AMD-Vi: 5/5 faults without the fix, 0/5 with it.

Janssens' RX Beacon Request case isn't covered — RX is already 
FROM_DEVICE (writable), likely a different root cause(Don't have the 
log, just a simple analysis).


> Best regards,
> Łukasz Budzynowski & Athena (AI-assisted research)


