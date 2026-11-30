Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E9F606A337
	for <ath10k@archiver.kernel.org>; Mon, 30 Nov 2026 13:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cEgeaZzs;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IaYtQWBr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQxWSe7F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P6/UYLiutKVVmv1IoIMWrm2fZBilVYwUnmAjYRfdflM=; b=cEgeaZzsPCH4eR
	D3fwK0DQxxWI7mEBgGG5w/G850meFEZv9o/iuVQs8UFCjtD5Wq0lv8w5SxpY+KuH5fo4z38/GGMtd
	by09R1VGAzyk9ga5EyAI1LSL7qpyK788JUq+wz5HvqLslts18JBwXF403SfCNnCLs1SV2+xcSSsdy
	xajyBZVbPvSK3JtGQEx6z/CIW5lVf7ndbarc4O0Qj6sB0p9J4D44q6jMp5AjtglOqyiLiSIFYQFpy
	PAWTQQ2zlNL5cgch46lLJoJSU1XReqaiMHMYkKI4KfF2OED495LO1bS+bUuGyY/DWVUfPOWIeFmlj
	3ljPt87D582dYbLtzYjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1TO-00000004ibk-3G5g;
	Mon, 30 Nov 2026 13:31:14 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1TJ-00000004iZx-32FZ
	for ath10k@lists.infradead.org;
	Mon, 30 Nov 2026 13:31:13 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8Vc21058028
	for <ath10k@lists.infradead.org>; Mon, 30 Nov 2026 13:30:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P6/UYLiutKVVmv1IoIMWrm2fZBilVYwUnmAjYRfdflM=; b=IaYtQWBriO7jRfhk
	96DjvRz0R+g5RzntbQNXg27NzYvYGpsMIqPQjBLIs9SrihdoU93Aoht9xEc/TVD5
	rJHdvQgfnt1CKf6KoNGiizUQJ/pziJKPrVk+SL0+Xgd1domC/e+NyQoQj4ciCsL7
	0jpGU1Zw3co+sK6cDcuQq4NUCBEPhmUNKurjmDvGrf7AUM93qsZny3H0I9wMmUe8
	P7oSo5Wvtk64Ud1qdsQtw2aiZBlWyCyEbWSyqma+f+YK9zR21HRfGTPWW4P9KivV
	o+bhfXNzAHBKloIBwk9te+vQeml0BuwR53BI9NcUZPeBTAhyfR9rTUJiqmH5zwxA
	T9sXug==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrhesc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Mon, 30 Nov 2026 13:30:48 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b2fb1f981fso128536137b3.0
        for <ath10k@lists.infradead.org>; Mon, 30 Nov 2026 05:30:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796045447; cv=none;
        d=google.com; s=arc-20260327;
        b=Z55L56gAEPruBR6BAwO3TSkjRKNisddfCT7pxFx+s/As6Ww5BEoFpCdnCiaN+BwcNC
         SNaoGmc8eVaLCwldFES2Qy8PwdaLZejD80rFaGgnY2GNvCkY9lKE7pQniy8gz0tp7Mty
         Dim2BCkBQg55tREkqqqxKuXHbadRlBDKW3cOeAGqUoLxaNZj94nnK4J+Sb8+t2ZhZjCR
         uFUkUaaTaXqz2y0vv4LctI7b3NJnScRZkurOyXH0jN7TNIc4zbU7AkWiqq16rjaaDdFh
         bKCToZRALeNfvzAu34TNunQDqIqxH5laAPEvFiUSh7f58m9aRAfHhO39xivrXdA/2yEM
         8j6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P6/UYLiutKVVmv1IoIMWrm2fZBilVYwUnmAjYRfdflM=;
        fh=P6wQxobNADTlyWVI5t9kcVbM8mXvzxc8psAeXnvYLeQ=;
        b=fTGoMYKc62r6DV6KzywTMa4vC/2YQDYIc1FAauKfV3+orCL8Wwpq//ZENNPkQLEcPO
         +iMBb/XNhIfA8f6mWs1DO0Nvrh3Xv/dnv0W6dwEKvSZTGBEI0yWdhPxBo0dMark0zZiw
         Pu9ey3GsUGu7eYCvyqBfbCkpoSZawzy8gXEblj9xearidAxZyu+oO4Q6tKPqiC6gcGbm
         QaSjK64qODqSZ/SN4+3PhxXTObsjIdqagxuwebWRfHOIW244cgCr3oT+1GgZzI+MWxhQ
         AOZV42MkF3BHjb4bMA4np2RtVwOnogaBtoUfuuqmVL+m6TCW3B/2UIES1n5w+yHbxmnr
         D0ww==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045447; x=1796650247; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P6/UYLiutKVVmv1IoIMWrm2fZBilVYwUnmAjYRfdflM=;
        b=BQxWSe7FaulEhgDifyQv4SYnyU64bE8PhrEtDz9LU61wEP9xVsyJla706+4yUw4oDU
         gCY/CMvI3XpvkmKqV9KYofOV5HlUAblbPt5xCaJZ/jWo9dOJZfmzyZ6Pn9xhC2IIOLBa
         RlV2NN0qKf1ysh8Re+t/DQRS/D+ZBUx08vBwVTX6T3Ea/Y1H0kxFLO70N3RqU2Ftu8iz
         5bO616TW6qioHu1WQIHGAhUMrk8gJUBCYcrETovjU8t6XXVWjD/yP79+s+KVTtVt4Kv1
         XG4BDG2md7c1smMQvgzVInUyoKt+lfzyn179F+HSOpgc6sBbN88K0+4/xeI+GenTRw4g
         rEfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045447; x=1796650247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P6/UYLiutKVVmv1IoIMWrm2fZBilVYwUnmAjYRfdflM=;
        b=SKg3N+Uwe5+zFFj23BcjvlOr02TOSM3/vj5+muCQz+q1L6oOywlKlLzOiYuzaGbhSJ
         u/hAQSLK16mrdgc/uK0z3se4Mjlm+HpR64/AyW1CQeNOMla2TGYlTOsZlCJirS3SdDLj
         DsdN0LEZbT9VQtBAIisrWK446EifpKMJo+0BqLkwxwSQ9hA7RdBNWR9Uo55OvCspMjsc
         KeQC+Po8FOVJQtyEV4QN283MvQ6rrnYoQKCYyAPdWvXwJqeJvsRlazz8yV9uM98ExkXT
         9qq88L8Mel6H8LwjNCo+wi3F8H95bkI2BanSxeSc4uy4vVqWaalJMY0+Q9O9TLE8gzfq
         zf6w==
X-Gm-Message-State: APuU4Z/KoLxuvtzkMJq1Uzulmzv2Fdlb4Q4NzlYc3VQ02qj+Nn0kxv3C
	R0yDk0Db4BXSxige2AkAd4w0W1kf1ozFNaAbh5CIMqnayIqWeerz/bXLVnqiZtkZ6Au4tu8zqCJ
	R0wH7+UiZTNP7NqvLpHNVxf2vBPMcXUCrg2K67m2FwPKp/sjeNLtrrh2bfTURUnuSNiZf9a0ALX
	BTUKVf++gbtnRQrzbQ/yeeHQVIlNe8YGVGT+yXV4xVLstNGChihzUC
X-Gm-Gg: AZFdTZeJa1vrx+CMI/w/rzpDP+Zap6nO4erERWt99CKfwUYnVy0JKoZvdXoQeqaZHCB
	1TMA9Nm0OLPI3zV2KgGuTv7FYkPDzwtGBHjO/qaxR6qOWI4joR987V4tea20kh8mRAoCjJm2x1j
	poWlW+YSUyNLpTjdduM3QqqsDi1xYott4F6P2lWf/qy79yBR1h0QgdWsrnct7oABTC/9qG0+TGd
	zrHKTqvoOjCjOhuMFDnF84yhtjMWw/dNVH34AMCrcVdL+X4X9d1lZSgTek+SZ9Mv/72DhNKRPmM
X-Received: by 2002:a05:690c:b1d:b0:8b4:dcd0:c84f with SMTP id 00721157ae682-8b5204eac4fmr149516287b3.47.1796045446342;
        Mon, 30 Nov 2026 05:30:46 -0800 (PST)
X-Received: by 2002:a05:690c:b1d:b0:8b4:dcd0:c84f with SMTP id
 00721157ae682-8b5204eac4fmr149515797b3.47.1796045445596; Mon, 30 Nov 2026
 05:30:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CABzKGg0_8QNsRUSPVuqygQVqqHxgXwZjKAbXj8nc1FCBV0=MPg@mail.gmail.com>
In-Reply-To: <CABzKGg0_8QNsRUSPVuqygQVqqHxgXwZjKAbXj8nc1FCBV0=MPg@mail.gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:30:34 +0100
X-Gm-Features: Aa3M54qiR19T2_HnjA2VRy4BxeqMZUjUTEneB4li7aOsYWYiInBsexG_AJ3LmHo
Message-ID: <CAFEp6-1qo-72SdHaYENZbCfb3eW5Yb2gUUO3e_4P8vyjti-CrQ@mail.gmail.com>
Subject: Re: [PATCH 1/1] wifi: ath10k: fix missing unlocks of htt stats buffer
 synchronization handler
To: Morgan Wong <pbodq2@gmail.com>
Cc: ath10k@lists.infradead.org, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX0JXLc6N1VLnv
 DtJkevO87hi8c6akU5Gzcno669ojXDMH4G0fHjG3RuYurKbFHqvxq4fGjAZoUewGoQAmdI7DrP/
 HcSaMrO1/1RalH+Xjux9EVskomJLqEr/7oZjHiv1aJ+iYbGCh+Oee/FYqcWu5c+riIXqTjS2Puv
 2B7qBUsTXaMNPyXAExH5SC8Sm95boL+wg0eARCvN9qktfa5RXlzLq55KZRBauSaSKIsvqNUpTbW
 ZOlbkWykDUNHFnvA1vDM8JN6N8OpcJp3d3a5OnEgVYORn60Q1zwOB864JY2HW6Ib0CGKCn2SuKl
 3FFUyYxWq776ouu+bTgI8HKQpgljNkiWs/kAloN3qtsm5pb+gHuwe7EsCgIFjAeaJNy5l5+cm6l
 cUtXFw+hEntyr60Q0lFwOuidEAlFfpItPfvzA1buJzFNxrC/Rm5q+iDvuq4jjV9pr4A0TT4p/rG
 Gm+8lo0qR4UoDBpbTMw==
X-Proofpoint-ORIG-GUID: rAyx_RWNHQr2VbJamMlrLKw-U2E7zuTK
X-Proofpoint-GUID: rAyx_RWNHQr2VbJamMlrLKw-U2E7zuTK
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d7a88 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=S4714KZlsFzFBFEp2lkA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX+6MV+uk6Ve5h
 CQkyEP4qR/2Ns07JneqE/YDDArDx2kqgqLUMK7pNpJ4LKvLcVl0I6UZb7BKh+JbHZ1pLdSojYFX
 nJcjeRNy/f2PwFD2HaX2Mq+kyXIk4NE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_053111_638232_C778D699 
X-CRM114-Status: GOOD (  18.96  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 10:03=E2=80=AFAM Morgan Wong <pbodq2@gmail.com> wro=
te:
>
> Unbalanced unlocks or repeated locks in the normal path cause kernel
> stall in the long run.
>
> Tested-on: Linksys WHW03 v2 with both radios,
> IPQ4019 (qca4019 hw1.0 with firmware ver 10.4-3.6-00140)
> QCA9886 (qca9888 hw2.0 with firmware ver 10.4-3.9.0.2-00157)
> on Openwrt 25.12.6 (kernel 6.18.60 with built-in mac80211 7.2RC backports=
)
>
> Fixes: cec17c382140 ("ath10k: add per peer htt tx stats support for 10.4"=
)
> Link: https://lore.kernel.org/all/1475852332-18217-2-git-send-email-akoll=
i@qti.qualcomm.com
> Signed-off-by: Morgan Wong <pbodq2@gmail.com>
> ---
>  drivers/net/wireless/ath/ath10k/htt_rx.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/htt_rx.c
> b/drivers/net/wireless/ath/ath10k/htt_rx.c
> index ab2d373b4750..59b575dd5776 100644
> --- a/drivers/net/wireless/ath/ath10k/htt_rx.c
> +++ b/drivers/net/wireless/ath/ath10k/htt_rx.c
> @@ -3942,7 +3942,7 @@ static void ath10k_htt_fetch_peer_stats(struct ath1=
0k *ar,
>   spin_lock_bh(&ar->data_lock);
>   peer =3D ath10k_peer_find_by_id(ar, peer_id);
>   if (!peer || !peer->sta) {
> - ath10k_warn(ar, "Invalid peer id %d peer stats buffer\n",
> + ath10k_warn(ar, "Invalid peer id %d in peer stats buffer\n",

Unrelated change.

>      peer_id);
>   goto out;
>   }
> @@ -3965,6 +3965,11 @@ static void ath10k_htt_fetch_peer_stats(struct
> ath10k *ar,
>
>   ath10k_update_per_peer_tx_stats(ar, sta, p_tx_stats);
>   }
> +
> + spin_unlock_bh(&ar->data_lock);
> + rcu_read_unlock();
> +
> + return;

NACK. Have you actually read the code and the patch? Please explain
what happens before this change.

>
>  out:
>   spin_unlock_bh(&ar->data_lock);
> @@ -4017,6 +4022,7 @@ static void ath10k_fetch_10_2_tx_stats(struct
> ath10k *ar, u8 *data)
>
>   ath10k_update_per_peer_tx_stats(ar, sta, p_tx_stats);
>   }
> +

Unrelated change.

>   spin_unlock_bh(&ar->data_lock);
>   rcu_read_unlock();
>
> --
> 2.56.1
>

