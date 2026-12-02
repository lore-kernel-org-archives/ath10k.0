Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED9DE606A32A
	for <ath10k@archiver.kernel.org>; Wed,  2 Dec 2026 10:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lvGi8Vvh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKlGtRBh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hdm2IPm5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZEAM0ct1O6tM8qZrdeRO/zWzxmOmL/wPQr55gxDCyZ4=; b=lvGi8VvhtwcQeI
	Sbtr1xSNKj+8KEDYU0OJAoN5I6wMaLbu1F8mkvVqEqiFnxDGumf9RBycnoQd2WgwWFeXO5DTNRnXG
	vS8tY3BrmoCh/Kkq+vr0vTEZt+bsGUaGSTHkse9dJPHOYWahgPKVzMvN0M0113OiSwaW0S2I1ALv1
	ir4p3sTUBw8klFGOkAqu3OS7tQv8r7cZ488zBhMTUEbLZYnmretYVv1Pn3L0Wz9KLRIIDDNd7ZImY
	ayGQh0WZ1xpQqhHxHdR8Vw5oFbdbxvsO1XMHdCtJ55V0EUwci0CJC9CeN2tpXVBaHZIqv2lyYa+yG
	DEJFQqBY/ksdq+li8bDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhAI-0000000Azg8-49oV;
	Wed, 02 Dec 2026 10:02:18 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhAG-0000000AzfG-2cEC
	for ath10k@lists.infradead.org;
	Wed, 02 Dec 2026 10:02:17 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pMdj3193314
	for <ath10k@lists.infradead.org>; Wed, 2 Dec 2026 10:02:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZEAM0ct1O6tM8qZrdeRO/zWzxmOmL/wPQr55gxDCyZ4=; b=NKlGtRBhi60e70O7
	OYC4iom8IBVYv94Roay+cjgXmwaaSin/K9jSuAHfT3Ol8kaFi6z6nF6iqNbdmoH9
	e4CfUckK977q7vGuDUznBFryyk946aHj4CjaXh1ftNCsXRMx39LDcjTcqaXKwuWr
	9pZ9MsS6ZEXw3bDcywsoKjALtbMqInGuNh16lNfoQCDmHz0r8DF7cXa66+gxKOmc
	34qWIjz3XSoUIJc9B2EFSZGSeIqrJaHLVubY4kZ25rxq2sJXxz47qVTfAD1DUnWX
	xN90NVPy2T/a88ATBoNfybIipBJ74riiZCRbc2GKgwp7vUXHr19PRRkuXgpKrOVP
	aBviTg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9313q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 10:02:16 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844cb60so2096739185a.0
        for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 02:02:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796205735; cv=none;
        d=google.com; s=arc-20260327;
        b=lZandcIEjxOuSDKGKvT9hniwdLsH4aaVVJpXuBs2dyHZdAWmyUnFJ6AoBN9wFlHb5g
         MV64lT0rQyUABKiOboYzw/fhnmamptSV5VIrRuGFdehiveeD7N148stxgj0vt5wF7/Qi
         5YTB14hOvM0MIj0VTCgk7VAhFPAU43DSB+LKN/pEJrDR+raWCnDpN3II8NY6ll7IrChX
         rrvdVdJ0+QWlcoFmNZKpBqrt0NFKKq0irN+jomDJnPbQjolyFT+7VxTkD3kjc7tl3g5M
         8c0UORPs5KAaM1DGutdiqa7aUncyBNM7qRTUqtm/uaf4CEeuDpG0ReV/p25c+4lXLfQD
         X1/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZEAM0ct1O6tM8qZrdeRO/zWzxmOmL/wPQr55gxDCyZ4=;
        fh=xGbppw17B8aTCyblX+fH/DdlY8oguCS4rW9AFlBT1lI=;
        b=VryichWDmNW7mB1dpNEJEDeQ2chZpgd5j/ikZh2EprefsGPexMDawPL+bsZ6tWbVdh
         Am66CbYB1QC0obelNf6Siv5B6gI6FPBTzGsdYIi9KrurFQ5qG+KXPSSA2hUhMt1t2qwb
         9Cj+XWq6IZd/Cw5x5Nl4jXJEza6P+BpzBgNIsMD0ty6m6hQ7sD43Y4piEopXCXNWurIZ
         mLYGG5qXygJ2hTyOhoJO6WNXznxpMqJJIp6j0mZAVVS9VGwcnFdBgCyE+dPq8S+i12GM
         wXx6JGR5t6JwqLPOSeVcVlWBn6hqokazmteEwIv/le/WyBrf87rdNuD3Eyc6798+/OsB
         rfJw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205735; x=1796810535; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZEAM0ct1O6tM8qZrdeRO/zWzxmOmL/wPQr55gxDCyZ4=;
        b=Hdm2IPm5TdzbLu4wNwWPHiKRe0Ocg0IuSDlSkp1jL1uMpOrTlewEZi+6TjiHRWjwfA
         ptPIiqL8i3OGcq1v+wgsXGpRkLqsMALtod3DJqK55+M147yCzOaCnKmzKn8lPS063sEF
         j+FdGZHg5IIb5ICIRao39YOojsEme9sMbvpYqxDVc818Vt6v7RX8OyHpIVicfL3c7/bx
         vvH4T+zTPiZMqhSoTdWiBrXZrxrLJ5QfpUxMyoAwqeKxUpH2Q8e85wwN+Q90UrXCLcsv
         v5mYpZG56WXddVAu0l5whpxPMFXQMjE/YG3mGFFftLC8caI9xSp8A+jG0S2+rNddTpaz
         jbSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205735; x=1796810535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZEAM0ct1O6tM8qZrdeRO/zWzxmOmL/wPQr55gxDCyZ4=;
        b=nQQV41t/EJzpw6m6gRgze1PU/VtWuHsTslIaTG7LU6MSMIy8yKk1ksr1E0UFRNjJ6N
         eNOjG/Cs8aKEzeO3vmOUDzbM/UF1xm9n2P08RGx0eJoyVY6xVSb+fh4k1gMCbMgXxcHi
         Os4j2eNaPGHnv4N8fLzx3wacz6tDaOrZfSFQtUlU3+bpNsyUnqmz4iHAGb5H49dBh+l7
         /z+lFrZHZHrHUCROfZ+SlX7M8VYbMzDGiuW6iyl25VXQH+njkZdlNAVrhfBs7l4nG4II
         Zfc5UpG0KARL/zsZDXt5wsejb6pXOrwWwgK3OFD8BdXUZi2v85kxpMsJcKu/CQ+ndtx/
         ylrw==
X-Forwarded-Encrypted: i=1; AL+hErEIL3OgIH904OsdOaUugfSeaHmHVvmWcphfY3N7YZBe6ThrIlI13wwCnIzFQWcOJdcZThI/w9Q=@lists.infradead.org
X-Gm-Message-State: APuU4Z+2nRZXNDGEoiVOhu2OzMkYjVTozNmW/RO+VkNdjzHaYNSWkhuk
	XrD1iM+UZBzCQNr8pyWdgnlRAvTgCFvbDD6EVl1kcDH5NQvnTG7+TDqhT6+RGh8cFrtAGFU5Um2
	Rx765weg605GW6D7Gr4tq+NwDdtSRvDAIycv/sD8F7BTAJbPxGfF9U4qs5/y0PzPNPcwBs6xsQa
	kB2/bZ7DNV1iPdVFrnRpHgWwY1O2PNyA3e8nvb9k8=
X-Gm-Gg: AZFdTZeq1sgkCYB/kR5oxmTJHjAz821y0fE8779YoFVM8El1YHOhz1xOHnQQ1+uPCxQ
	My/3Krt74KXfqPM27whNf5a/PVcFjy+973Qz2ueEGuASc39+Gd5lmxaJki5KeK/E2RrHspQjVLf
	oZRQWpX/SmelGcqlPaNsxI7XHqohKI6d48FkktVmC4eJX1txqXazpxyxYbd6tYfOqgl/9UQRqto
	IMMBt/Tz9CB7mRm8rC6KTo4ac/vMYxf1com9pmsGhEUf44VmOAFRKJrZ/Mo3uDIO+B+UZbhewE=
X-Received: by 2002:a05:620a:170c:b0:945:f5c0:a630 with SMTP id af79cd13be357-949bab34e4amr7318290985a.40.1796205735054;
        Wed, 02 Dec 2026 02:02:15 -0800 (PST)
X-Received: by 2002:a05:620a:170c:b0:945:f5c0:a630 with SMTP id
 af79cd13be357-949bab34e4amr7318285785a.40.1796205734512; Wed, 02 Dec 2026
 02:02:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com> <20261201-recovery-v4-v5-5-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-5-f980968eec16@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:02:01 +0100
X-Gm-Features: Aa3M54pN6Pvka9zpsgcjtCnSajvuC6zn-p-VMolsIPupnXiOIDzvpogaOZKoIMw
Message-ID: <CAFEp6-3=yYjeQqZFHANDOrCyc__qi1yCjtd2j99Nj4=DJV1n3A@mail.gmail.com>
Subject: Re: [PATCH ath-next v5 05/12] wifi: ath10k: also wake remaining
 blocked waiters
To: Kang Yang <kang.yang@oss.qualcomm.com>
Cc: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX1v8eN18M8jxl
 rCyJbmM3QnL+9S5F7S6eRLHyxa3Dg2jbMieKXBgAdB8+QnftS4krY1vKsa6A1EaJ+indFEu9aOf
 hatRlkcwj731eUmIocXMOewpn7ek882+tTk/tTYmb14LE9hESyUMHLk5tmamG11kxEkHTV0I5ph
 lf1PMm9sr0LokqdVD1/3o8O1EIujYLvShBBQSyc8ocXYm1at5kSYHp9djWnJb77EudDXEcFuo2L
 GFJjBZNv20opccUJQhLx6JKjJjZVgVi56g/Puoe7fS297EUqu5pNO9PT8ioTIoBrx+Arvt4B7zl
 HgQRuBwtcn1zcRMSqZnem6QCRMvcjz1mcLf+Z9bItqHTsS782xqlX0rSrLZxwiDWmVaUWF9s81F
 gNIUtuEDo7RSB2WxlqMiArmgQ39zwO6IaLOdXlN6JqSx5X7zS3FzkOLFE2v1ZVbiOLz8Woqj0Tc
 iiTzZOKe11lXEW1Nfxg==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0feca8 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=HLf8MSmgsh8yFXrxHvsA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX5xwfbGM7a8Ov
 bujPb7eGZDfLu26PgqlWk9nFkl6gdgTJBkifoWXmW5fAGPn1ZLT3ElHJxz2rsTk93VJ1shJpmW8
 ONZFi70E4v1jfW9p866BlsunSaX1/eU=
X-Proofpoint-ORIG-GUID: Kfx-rEo2WFJkBgTw054cBk10-2V2FJY4
X-Proofpoint-GUID: Kfx-rEo2WFJkBgTw054cBk10-2V2FJY4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020216_670386_EF517FF4 
X-CRM114-Status: GOOD (  21.68  )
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

On Wed, Dec 2, 2026 at 7:09=E2=80=AFAM Kang Yang <kang.yang@oss.qualcomm.co=
m> wrote:
>
> ath10k_core_wake_all_waiters() still misses several completions,
> leaving their callers blocked after the driver has given up on the
> device.
>
> In particular, callers waiting on peer_delete_done, target_suspend,
> wow.wakeup_completed, peer_stats_info_complete or wmi.radar_confirm
> continue sleeping until their individual timeouts expire even though
> no further progress is possible. The WoW and suspend waits are on the
> suspend and resume paths, where these delays consume watchdog budget.
>
> Add the missing completions to ath10k_core_wake_all_waiters() so the
> callers are released immediately.
>
> peer_delete_done is not otherwise reinitialized before every wait.
> A completion left signaled by recovery would therefore make a later
> peer-delete wait return immediately. Reinitialize it before sending
> each peer-delete command. Introduce ath10k_peer_delete_start() that
> bundles reinit_completion() with ath10k_wmi_peer_delete() and use it
> from all three call sites, so the reinit-before-send pattern is
> applied in one place.
>
> Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
> Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189
>
> Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/core.c |  5 +++++
>  drivers/net/wireless/ath/ath10k/mac.c  | 14 ++++++++++----
>  2 files changed, 15 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index e907ca1aed3e..f47727d461e3 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -2542,7 +2542,12 @@ static void ath10k_core_wake_all_waiters(struct at=
h10k *ar)
>         complete(&ar->install_key_done);
>         complete(&ar->vdev_setup_done);
>         complete(&ar->vdev_delete_done);
> +       complete(&ar->peer_delete_done);
> +       complete(&ar->target_suspend);
> +       complete(&ar->wow.wakeup_completed);
> +       complete(&ar->peer_stats_info_complete);
>         complete(&ar->thermal.wmi_sync);
> +       complete(&ar->wmi.radar_confirm);
>         complete(&ar->bss_survey_done);
>         wake_up(&ar->htt.empty_tx_wq);
>         wake_up(&ar->wmi.tx_credits_wq);
> diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless=
/ath/ath10k/mac.c
> index a51eb070d987..576262d0ab6d 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -837,13 +837,19 @@ static int ath10k_mac_set_rts(struct ath10k_vif *ar=
vif, u32 value)
>         return ath10k_wmi_vdev_set_param(ar, arvif->vdev_id, vdev_param, =
value);
>  }
>
> +static int ath10k_peer_delete_start(struct ath10k *ar, u32 vdev_id, cons=
t u8 *addr)
> +{
> +       reinit_completion(&ar->peer_delete_done);
> +       return ath10k_wmi_peer_delete(ar, vdev_id, addr);
> +}
> +
>  static int ath10k_peer_delete(struct ath10k *ar, u32 vdev_id, const u8 *=
addr)
>  {
>         int ret;
>
>         lockdep_assert_held(&ar->conf_mutex);
>
> -       ret =3D ath10k_wmi_peer_delete(ar, vdev_id, addr);
> +       ret =3D ath10k_peer_delete_start(ar, vdev_id, addr);
>         if (ret)
>                 return ret;
>
> @@ -5893,7 +5899,7 @@ static int ath10k_add_interface(struct ieee80211_hw=
 *hw,
>  err_peer_delete:
>         if (arvif->vdev_type =3D=3D WMI_VDEV_TYPE_AP ||
>             arvif->vdev_type =3D=3D WMI_VDEV_TYPE_IBSS) {
> -               ath10k_wmi_peer_delete(ar, arvif->vdev_id, vif->addr);
> +               ath10k_peer_delete_start(ar, arvif->vdev_id, vif->addr);
>                 ath10k_wait_for_peer_delete_done(ar, arvif->vdev_id,
>                                                  vif->addr);
>         }
> @@ -5955,8 +5961,8 @@ static void ath10k_remove_interface(struct ieee8021=
1_hw *hw,
>
>         if (arvif->vdev_type =3D=3D WMI_VDEV_TYPE_AP ||
>             arvif->vdev_type =3D=3D WMI_VDEV_TYPE_IBSS) {
> -               ret =3D ath10k_wmi_peer_delete(arvif->ar, arvif->vdev_id,
> -                                            vif->addr);
> +               ret =3D ath10k_peer_delete_start(arvif->ar, arvif->vdev_i=
d,
> +                                              vif->addr);
>                 if (ret)
>                         ath10k_warn(ar, "failed to submit AP/IBSS self-pe=
er removal on vdev %i: %d\n",
>                                     arvif->vdev_id, ret);
>
> --
> 2.34.1
>

