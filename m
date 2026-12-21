Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC96C606A31A
	for <ath10k@archiver.kernel.org>; Mon, 21 Dec 2026 08:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FE9o0r3o;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ccwBHi9G;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfjmvZeg;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e238ldiW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=03Oeiw0bhPHSevcfBK0ptqiDAz0bvgttNk5nZHDlPic=; b=FE9o0r3o7psoDU
	9b/PZYz2CKPvDNyEEdNBcrQUGANW/xuCZbD1BdVALi97CVdbntKEtVvpfLrR5iqc7CeAonP0AVY/e
	0IN1JPboKTlTvV9HaPdg/zYyPCvtcp4+LfulZn8uEVq7TTbU1nOAMlFs4dpM1UW0qbUU0UzVr/4HD
	UnzPt0Qco9UIoDp54M3k35J58Z9xaWQHUaZ0bGFLf9WUNE6zrIU+QFwj5eN8RlfMOc5UINbBn5GnW
	1tcqJojJiNV6ZZAJEukxjOtxf6dgXk/FAgcgok+kgjXFEBpQI70qkEKkuCqHpickYEY1pzen5TchQ
	60CSF3hbueDSHRTUrCQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYgE-00000007SdO-4BRK;
	Mon, 21 Dec 2026 08:23:39 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYgD-00000007Scy-3Ktx
	for ath10k@bombadil.infradead.org;
	Mon, 21 Dec 2026 08:23:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=03Oeiw0bhPHSevcfBK0ptqiDAz0bvgttNk5nZHDlPic=; b=ccwBHi9GPm0wSSGotS8iiyw4DS
	8ommWpzcgFzaEpPdwQ8PcxkMS2IP08lJ9Y6Avln+JNtGTcWwMzw2MeD2aaGyu1kt3ryhZg6e8YqHU
	69skRzEJEOzJ5Ng1EQsIW7vqlVgw6PnxuQBIfk+LJUeOl7cpOtUzXkp2ZkVw68MuhYDnqbSEq/g8M
	kgpFoR7cSGgva/usWSrg5HfIA2TBVTkBn7sHZ0owpNPdQUfKFEI+cti4Jf0S2eMoe1hczVmYyYv1V
	bWG3LGDj+T1/qtlx0fi1a1AQ9MP94n0LDXn1X6SVwQMdl5nIl7YCfbZLAZSHEeV0wUhcTORQKGKLJ
	K0VyjyRA==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYg8-0000000AHjD-15pH
	for ath10k@lists.infradead.org;
	Mon, 21 Dec 2026 08:23:35 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pek82961617
	for <ath10k@lists.infradead.org>; Mon, 21 Dec 2026 08:23:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	03Oeiw0bhPHSevcfBK0ptqiDAz0bvgttNk5nZHDlPic=; b=WfjmvZegHulMFq7M
	PfhbQzZjEI+qs9fvQtfuWwMwr76cbX6ZoJYV/XKmiWw1AhFSqU0aikV0BPURbZRI
	cr1rCEshwM4BZPS5jVpcLhh3QJm8FUf5Rlo3g3uRuXM1kAnzbaAkDGLlENSP0gR4
	Wvu6pqB8zIgzZbL49yiwUM7RJGbz1eyUtD/mPt2LU/6dQrqJpl8EbdPiDup5tb10
	jY2cJrWaRBqfkQbi3i7zrGh1GnYxXFUJTID7/9Rc3fU2/ZbC4wV1Utx1W5/du9bV
	9LvQNOSCxcwqWcIlsfAbhve0n1i9itAsToV3QJAW/NuHamfOZeEmwQFezjDPxtE+
	gYqkUw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hwdr3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Mon, 21 Dec 2026 08:23:24 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-952cd9b0194so268943985a.0
        for <ath10k@lists.infradead.org>; Mon, 21 Dec 2026 00:23:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797841404; cv=none;
        d=google.com; s=arc-20260327;
        b=d3FonyxLQLRAmZN70v7YRmirGX9jhGPKH0djRGMB5rsmLWd/+FBC5jMoj+J8zCPLLB
         bPeWkx6ZTQle8rmq1LgR9LYg3clxi+RtNZMBRTj3UaAYGNQGFpkkV6c7qel9Fj3vzCdi
         km8rQvL8WztnWnvgIk+w1kuaelgUduzX9tMuCHJKEYhoGSyAfZV4Xrx+/MT13Iux4ZMP
         aORn9lslm3xAb8zyTizrPuR6iB0mOCNFbPeofD/FLAEw0C+WX8xA/NGWqbraZSEedCI5
         1XpMfkJUfSh/hlE/V4K8uFyL2XFcDs+9FpBmn5A6gbwC0WI//g6H6l733OlmZa+H1gnR
         LxtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=03Oeiw0bhPHSevcfBK0ptqiDAz0bvgttNk5nZHDlPic=;
        fh=57/hRdkp75a1B55jWu5Mar/5DO0Yp4dLYrzriGuB+zU=;
        b=r7FxNmXehzeRY5nKQtprtLKANm9P/631HNPh4MCPRP/DqbXZi5UvPuCbvWzJyRgZMG
         PuYHhEAD8GbaPuVE+TsuposHoG3B1qBnBRFG9Ea1ikD2qcXhs++zqsKQY5n7VCTfg3b8
         vIcDzifb3Yz0qpB+Jz44bh8R/e8vUMmTiYva4FsWueWfn0EGhIsqn2NLAkCIxxV5/qo5
         TB+z43VMpJ0V+SqhMNlRC5ZcNocsbCdAWc1WkjKeOaqvTklMuZ78s64P3HCkc85kHQrh
         W8amhy5VEuujOrgbtEhA76tkO48b9bwdYboMDntHVDRSwOQw+D69ZRMz79X9R7IsyaZJ
         OeEQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797841404; x=1798446204; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=03Oeiw0bhPHSevcfBK0ptqiDAz0bvgttNk5nZHDlPic=;
        b=e238ldiWXkzc9yCGmka1XNRxTtU6zPjGSfPxXgjRjxA5PYKJ2fbTFeXSYKEr9XJB6D
         mFUcWrwCoIAH5+0hUOAsXjoNzSlXa2XLeN8inDTSmkNkUaoruOgmd3xcuMmbTEilLSL9
         Gm+IlUn6sExHQxvS19n5xj4Qg4emzfmQZpPdarf4i0C1bREItZlW77i80Tz45ScMIier
         HdB+qYv3rXJRgD+Wd8iQa2ruULJrg4gcXrJgtYtbBvd1qJYfsMsUVQZjm45gF0Sr3JfY
         SI2OZVsrcVgXnUR2bronbImnmsX823nPisbj/Zlwk+E6pbE5nBJsx8EnC63QSqaCDu8e
         8FiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841404; x=1798446204;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=03Oeiw0bhPHSevcfBK0ptqiDAz0bvgttNk5nZHDlPic=;
        b=QNDSrZBEk5bxySuoakIrQvak9KkJ2HwtwTi3r6N39lyebEGawIyZuf9u5uFPa42slP
         rlSFYdyMA6g4B3Sq4wltqhY3Tsrh43djbv5fgr5AFGVUaxy+xE5LPdE9tHLowrVrzFrc
         0g20megdPiy7Xb+xB6+s4C37YpWVF8ajAGsNlCbf38crQvWeiUQ2pezJy1nOeXDpxzb8
         W5ClhQZlGt3S7HCCdir+4nZzcFwmorA0uNUx1kTAd6TFl4ypl18uYzH9bhZfv/lrkq2r
         UwafDbw2PLVXo+hAPfpg92eIgAyOVf4vou/1Qrrruc2dBSFNfI+seMCQHWft/DigZRT8
         6iCw==
X-Forwarded-Encrypted: i=1; AL+hErFUqMuqUuwcxEH0Iy0Z74q2R3lesSNIoXaGG8P8eUbOqKE3vOdMxFxi/uFaWy/693qKFODJOhg=@lists.infradead.org
X-Gm-Message-State: AB4q+uGXWTSxulDMtEgX7zTyggbmNAWBjV6GZm7Gl1F1KnbRx1w7mx4n
	8bLh3xqsoYBMp0beeWuC8VywamWoDzhDhFxC59O7+WBCV1wrJfDyhkT6T4qvwIhu+7GhEu2iKDH
	FoRRFxP5orE9iAfH+6eP41sKbdFJBXgE+neAoXDt42WovTOrqzZsL8LxrWLiGsdxf/mpOgsUSEB
	Q7Kc2/cBFYJyJJorXX/eEzYHA8iqQw1EQti8Ur3SY=
X-Gm-Gg: AZFdTZcRwSec30QofvFj+/brpKezWxdQEVQwA18m0CkeBWPHoOzL/AeRcJiaLINShkP
	Lbiohj3v80vXUxK+HNLZRsCEqYsQwOjA1G7DmL/9ng3lu5MxfFyx8rDcw6OG9rg2DWbFVvWxeKs
	0a40/StFNu36s/AJ712MXolMM2FTjCPvqcROB3OKhIov5L50G4dqdFdnEQpZpRaJkfEoDKqESRP
	DxW2FRoFfj8DucO6g9931I4yw3NuFnPVS4oOzUCMshOC6/lWqT76ShxULuZhHhp4wHPkWADB25/
	R7qAQe+9P0CYoSUvXmZOHbqILMPdKuc8ZuFIObU=
X-Received: by 2002:a05:620a:4711:b0:94a:70bf:23a4 with SMTP id af79cd13be357-951dd5b7034mr1234644385a.50.1797841404077;
        Mon, 21 Dec 2026 00:23:24 -0800 (PST)
X-Received: by 2002:a05:620a:4711:b0:94a:70bf:23a4 with SMTP id
 af79cd13be357-951dd5b7034mr1234641785a.50.1797841403659; Mon, 21 Dec 2026
 00:23:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209133448.1144601-1-mick@yoxcu.de> <20261209133448.1144601-4-mick@yoxcu.de>
In-Reply-To: <20261209133448.1144601-4-mick@yoxcu.de>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:23:12 +0100
X-Gm-Features: Aa3M54rlH8pTU1h314XouOpKCbqbyy7lUcUmRYy9g8c5WvtNv579u0TQo0BNPyQ
Message-ID: <CAFEp6-0AznE+TQDbeSikisqdx2WeKGjKqW8ZfcmNOoM5XWFL5A@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] wifi: ath10k: report WoW wakeups to the PM core
To: Michael Auer <mick@yoxcu.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: NgUjQqTEIGboB9MnPnkUIW6afe_dby7q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX+09bd3ht9bv1
 CpEZ8QkQgVBeOQohMusrlUsUDECnMfzLQZ9HH5FNGSSePI2F7EjvFrjxVgZiF95UjYI27tLBTbw
 jvcJ/plKqVA/GFP79WMGH56l+xafQH0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfXyJ3Dv97rxQHL
 Qp1gD4Hmc69BciZwqNaUZMzgSN/uUyEE8l3KjVDbPWulUdm9LhIXY9uN0kwsZRwEVhkDIYegW9K
 utvRSbwkw6pHcl980CKUYQvR0kq7+Xon7nr3gYkidMaWzfMYs06VuJOwORiNtacZWohrdxV25mc
 nY8ZmtBIFS70AKGFFCw717QXeNqFSIreUE7fzunDQhv6TCYEv2l7gA2DN9GgxjftDnfYxDPrhZz
 ucPw5FZXHQf7R46OGxA6WzEAvSdJbMNQ496qpjit6VWGxcZX6LahvQUsCBwagZK/Ly7EmgOGju4
 Dv/KTJ/SnVcSLgu6J7antP5zIuktgrHybaLTS7TcyQeI9Af/xyqpiv4Vm14v+Di+2IGjLj16vBQ
 Oyh8yHz1L9rwJ8q0JWsUJJ/Qod1uc/8ntbquPNukPjms6MKe0WooHJuLtlJyfRxSc9iNKs6TLsg
 Lkxcl3lAuaD5fhMGJ4g==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b28e1fc cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=VuIZg8p9lIojdXLxNgoA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: NgUjQqTEIGboB9MnPnkUIW6afe_dby7q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210023
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_082333_598417_B9B16CEA 
X-CRM114-Status: GOOD (  25.67  )
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 2:35=E2=80=AFPM Michael Auer <mick@yoxcu.de> wrote:
>
> ath10k does not report a WoW wakeup to the PM core, so the wakeup
> source of the device never counts it, and user space cannot tell a
> network wakeup from other resumes. Plasma's powerdevil, for example,
> checks the wakeup_count of each wakeup source after resume. It keeps
> the display off after a network wakeup and turns it on otherwise.
>
> Call pm_wakeup_event() when the firmware reports a wake reason other
> than WOW_REASON_UNSPECIFIED, which it uses when the host resumed for
> another reason. iwlwifi does the same since commit 06ae2ad413d2
> ("iwlwifi: mvm: report wakeup for wowlan").
>
> Report it before completing wow.wakeup_completed. Once the resume path
> continues, the system resume can finish and stop counting wakeup
> events before the report.
>
> On a OnePlus 6 the wakeup source of the WLAN device now counts WoW
> wakeups, and powerdevil keeps the display off for them.
>
> Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1
>
> Signed-off-by: Michael Auer <mick@yoxcu.de>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
> v3: unchanged
> v2: report the wakeup before complete(), also on the parse error path
>
>  drivers/net/wireless/ath/ath10k/wmi.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless=
/ath/ath10k/wmi.c
> index eca6bb189577..e12fdd5aabc8 100644
> --- a/drivers/net/wireless/ath/ath10k/wmi.c
> +++ b/drivers/net/wireless/ath/ath10k/wmi.c
> @@ -4665,16 +4665,23 @@ void ath10k_wmi_event_wow_wakeup_host(struct ath1=
0k *ar, struct sk_buff *skb)
>         struct wmi_wow_ev_arg ev =3D {};
>         int ret;
>
> -       complete(&ar->wow.wakeup_completed);
> -
>         ret =3D ath10k_wmi_pull_wow_event(ar, skb, &ev);
>         if (ret) {
>                 ath10k_warn(ar, "failed to parse wow wakeup event: %d\n",=
 ret);
> -               return;
> +               goto out;
>         }
>
>         ath10k_dbg(ar, ATH10K_DBG_WMI, "wow wakeup host reason %d %s\n",
>                    ev.wake_reason, wow_reason(ev.wake_reason));
> +
> +       /* UNSPECIFIED: the host resumed for another reason. Report befor=
e
> +        * the completion, so the system resume cannot finish first.
> +        */
> +       if (ev.wake_reason !=3D WOW_REASON_UNSPECIFIED)
> +               pm_wakeup_event(ar->dev, 0);
> +
> +out:
> +       complete(&ar->wow.wakeup_completed);
>  }
>
>  void ath10k_wmi_event_dcs_interference(struct ath10k *ar, struct sk_buff=
 *skb)
> --
> 2.43.0
>

