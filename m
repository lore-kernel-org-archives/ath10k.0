Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90962606A322
	for <ath10k@archiver.kernel.org>; Wed,  2 Dec 2026 10:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zfpK74qb;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MFZFyT/1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FdOZ5MHD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=773ZsnnrRoSoNkm71LhofnfiIyuYL2SOtUdOPa5G2Yg=; b=zfpK74qb6Yjbvr
	xAIKmr1bO8uE8F5+o9encu9gc2+EGRoPZT8MXtMTu0IpnZT/ybqwbpKPaOifdgpByvOzQUCS6puOj
	/CS7euM727FwFGTof1wkOCBcjfEauYzR2rJdDgOF380AHJIgvJtIbCdJ4XwBYbMdeYVdnVg0mWjzM
	f2oyGEjDZVzU2k9cRGIdmhfhRXTb2l2RDk2RHrBvo+ratG8EXiVQCLrJCO+/zYeCQPLQ16eknZyO5
	/OS7CzgkXD38gVee3Nrl3ypRZZdi8ke93GmDbwI0J0qFZLdYcY6aRKgw5BNV7FdqUIf95gUpWseDs
	fJbSs7rUwvwAXfMGk9Ng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhEk-0000000B0O4-04tg;
	Wed, 02 Dec 2026 10:06:54 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhDI-0000000B06k-2oaa
	for ath10k@lists.infradead.org;
	Wed, 02 Dec 2026 10:06:52 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p0GQ267783
	for <ath10k@lists.infradead.org>; Wed, 2 Dec 2026 10:05:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	773ZsnnrRoSoNkm71LhofnfiIyuYL2SOtUdOPa5G2Yg=; b=MFZFyT/1cDWp6NdO
	hLxgp5RtL5PlcKJplIRqr7l+h6I9ehmMMYMp6W5/BT30zG6MHCHaLSPkmtaOPfPX
	y9UgwZwATf02QNe3AHSk7DYJYEqUxbkHUaZm6TxzHgaF4Ib9IOjLVxBebXnJ2EtI
	xA4PkxkRuC22nr9FnXbYthUXyVHJUBTS80BYRAe+2nE+er7OCYbBO4VqSkkirhC/
	G2FCS+0gFg4pEsaaavo0bntqSLy5RFpG0IsN3JPP+TYjGvC1Cdc21cuq6rImxNpd
	2u9F7DfhxK9WqjGDU8GsRnI03zNy+Trnrsz+S2mGsdhoYAEBwD/F89LcMDFv890M
	8xg+SQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax3db2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 10:05:24 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844cb60so2097197285a.0
        for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 02:05:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796205923; cv=none;
        d=google.com; s=arc-20260327;
        b=d6DlyXrtbH/5uJBukEuTG1sXdy4FQCCG2iEt96fxvxtRPDapvuvS6ixF0HB4AsOz+r
         qeOf/G28fvpQs6FttIiV8q2u5ERcD7Zj/L2SOu+r4HHk8t4FUhs5acXcY+8h8ivtwpgZ
         twQfoJ8y7MNlRQkHD1IC9oWohW1OeQmzhieiIr0VpAiPXBAqm612+gWzFgndB/l9xXYE
         23P0vRZ0z88AmVLAu/8It90eNgeGS3M+9WpNI0EXyjaaXeNwDt6PGJofgMMghuD4OK3p
         jRNB1F9li2P+Sv4Twde9XodTE2uqS4Mh7RF6fDasD8GadhNmNb8Ncbk1Yk/Y1dkfxJbX
         64Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=773ZsnnrRoSoNkm71LhofnfiIyuYL2SOtUdOPa5G2Yg=;
        fh=aceHeHLbRV2Rs2XW5tGLDFzjdN4fMWAMyMeecOCuNGY=;
        b=grtJlkwsKX4GJ3Us6bZzbrpGobDaXca7voHHuY6MOaoaO+wCNCkYMJfVSOecMwqwH6
         rfs4kJu1a/6XoiMR5VrDqwv0z6owPOxdTcQ3PFrm96CFUMgdUSxY+zFHKPjRKq8wlehE
         xdKLStEhCjfgsrTZFAibsCNFMH6qFdO4QwJqLdnT217RFdCHGhT7Pzx1YQV5rO6F1jJI
         1hujc2zmSlUM3gjkmWrbKrXA+m+x3xWXKUnJA3ponLJg4J9mCrrUkDvog35Zg4Lxdm7U
         gsBFMV3ajovWcLy51A9oHXexYq39AK9CKpBCC03c1WTatUb7e1Aq/p0O2s6B4Lf8jkfD
         pjdQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205923; x=1796810723; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=773ZsnnrRoSoNkm71LhofnfiIyuYL2SOtUdOPa5G2Yg=;
        b=FdOZ5MHDqJqJ0r9g6Fj316D0vkGKafX0JWcz716LGuP9rGCGMA77b3dcNM7ukKND+V
         yMIWHVaxFbxYfN0+SAt32J+NQPqCgOb6DwWig4J3IBt0e+FYFjfXDGaHjCkWU3B8+OL6
         D9hSLAIOiyB84+VePD1eZZLEcfS00my2u4TLqhsksH+yyFU4mVt9p5GcAfaOYQO9yDiz
         iWR9mUParDgbxtSyxz2sH3C5nQs4BUP/MIx9XDS1x2qbqAcqXFR74EYNZgA3Q9NjDesM
         IFZg8Xn3zEhXc+5UogF3jdZGyYSckfRng6gduVi2LPaEEIyRDzHFdweMvIxT2mbrVbKO
         lQjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205923; x=1796810723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=773ZsnnrRoSoNkm71LhofnfiIyuYL2SOtUdOPa5G2Yg=;
        b=fujOpjiv1th2stTbQ1bt6wZXb4FkyJ6FF2H1XgmElGZn/TMhEH3thpJL1emJf93XxC
         d96WhlYNHt9TmUkq9PulmXCQLGz7C/x0Mx1MMqpAkG7uSeGe5oBFT28rk+b5Fn9w8xaY
         P2DbE/O1yycZ4ZQ2nCAMkYCjoF8Rvbw/gI1mVOilVHxjMzgnzbqbkFOQnhOdcBvssmxr
         5kuSn5dH8wPxnUDH26usXqgUrLFiwqXeTgYfZ0ypMxcnnk7r5OP3reOOmAzZQZagGNt/
         nb1xS8Z1Fhn6UkkbVAN1su1C/qHRIhBMXx2EePd/yKuJdc9nuzhFFGj9r8t4y3YGScN0
         mlOA==
X-Forwarded-Encrypted: i=1; AL+hErEmD/wcGfR7ZmTjVW0g/YLxr7bma3siW3qOesTB5MBLOoE76uUHMEub5+IASX4/QwH+20Yf+IE=@lists.infradead.org
X-Gm-Message-State: APuU4Z8+AP+HGlvjyWxh0cdpTFihbqiBSTfy9Vp5xP3zwu4O9OU/H9LV
	nHTWzU6uVIjgQdwAH6JlDZAVctCKIOnZxNjT4B1j12Z2/tlwxswp2B5jsYiSv3cedgpQSwSgO7S
	vY52hs6lS8hsIO5DwB4G//ND4/qHvMVgZk9Sl2K9roBbKMB+hddHvx0M4sc92P6le8GAWmJCw2R
	QLbmOt3voQ1BNhDx/2BF5ez/02i7BlRm7+C5RkfBM=
X-Gm-Gg: AZFdTZeBZoAWe2lScKvSu9ZvJHc9vrXquYKuVAHTWXXqMhyZu7UyvJvnXyaCVg9Hqy/
	o95WGFlC9gVuJRdFgK2yy3bLxGTiizi2JzP5mn8QGKZJKkJbPotP3GJIzN8/5FrfZzHC/EkXAE4
	G9k4QMl4qc2SmMvxIfteSSTJ8BfGa80G6UKo0u66w8pH288XtgFqcH74WawiGcJYYeOP5qQkcGO
	oG+Biox29a9MyBtGbEbUxQ5l89R92+3EMeatgt6o2I8ZKaKcxg8+PI7S4ffho8rOYohJz4+BEs=
X-Received: by 2002:a05:620a:130f:b0:93e:95ce:5394 with SMTP id af79cd13be357-949ba81953fmr7087102385a.2.1796205922966;
        Wed, 02 Dec 2026 02:05:22 -0800 (PST)
X-Received: by 2002:a05:620a:130f:b0:93e:95ce:5394 with SMTP id
 af79cd13be357-949ba81953fmr7087097985a.2.1796205922477; Wed, 02 Dec 2026
 02:05:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com> <20261201-recovery-v4-v5-7-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-7-f980968eec16@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:05:11 +0100
X-Gm-Features: Aa3M54pt9PbeCjsJerIHI9RQEBCmuLEZVXk0BFLxajNHGStCGMksZvsaGEBRT1g
Message-ID: <CAFEp6-1GgNgv4CDJK62LKOmGMp04vuCs5Tiy8hE+9gviSndiyg@mail.gmail.com>
Subject: Re: [PATCH ath-next v5 07/12] wifi: ath10k: remove now-unused
 driver_recovery completion
To: Kang Yang <kang.yang@oss.qualcomm.com>
Cc: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXyfvxO+mN3gaQ
 EDrLc79tgJ3aRgBKSf/ctwXYmkCllHto4sPGNe1d5Ec9O6IYV3jh3GSYtOxUFxLOJiwp3lT7IBK
 p2XcV3wDBfwJ75dbnTGbortZxp/4Elc=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0fed64 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=3EeqPOl3a0inpRUtf_EA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: mJyFVM3cZV2HSoSTWioez4iyMUbQ8J8k
X-Proofpoint-ORIG-GUID: mJyFVM3cZV2HSoSTWioez4iyMUbQ8J8k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXxEH9nk0P+BZB
 wUoxdnCt2pmRerarndV6YEvwM1kHzBUGN1ixpPqcmasJwMNxaQw35U23cG2djFDctgOmZfe2CJh
 8w8cooEylM0bg5BmaT8T5uO73gVlnLj1orhxQhfH0gp10Jt+LrlSaklid6osNsimg+Ik3Ez0e6A
 TDNSdK/MZ7EQzsAm28BkEHBr6wXKuxvbk8rVWP7GeX/99O5tu2XmU0aBU7pH7BJsdSTbHHnwjBY
 IxI/+maUl8JZRxdNS7nvX08jwcupEXtua0Go/gRmGvlHb1wbQtlgXPLU9Ux3PmTxb0nHvRIS7dR
 qqeagPDaXZEmbEW7yYNEiYL2qOYwrFxYnlJIfQC8qJ8Z5rjrM4+osyu0KHvFCFitJBy/k7YB//Z
 cl8z1kKQqRjy9QWzPhxaa6aMbAex5TxIcHHMLFsN8Y5ld3pQpsHfWB97/KqxLXcfg05HnKRc5Oz
 j87q7CJ2+K8xHDiEibw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020524_854094_1D20BC27 
X-CRM114-Status: GOOD (  21.46  )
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
> The recovery monitor no longer waits on driver_recovery, leaving the
> SNOC remove path as its only remaining user.
>
> SNOC removal only needs to ensure that restart_work and
> recovery_check_work have stopped before their resources are freed.
> cancel_work_sync() and cancel_delayed_work_sync() already provide
> that synchronization.
>
> Use the work cancellation helpers in the SNOC remove path, then
> remove the unused driver_recovery completion and its initialization
> and completion calls.
>
> Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
> Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189
>
> Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/core.c | 3 ---
>  drivers/net/wireless/ath/ath10k/core.h | 1 -
>  drivers/net/wireless/ath/ath10k/mac.c  | 1 -
>  drivers/net/wireless/ath/ath10k/snoc.c | 8 ++++----
>  4 files changed, 4 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index c3d1765e852c..6a6a5ea25cb5 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -2631,8 +2631,6 @@ static void ath10k_core_restart(struct work_struct =
*work)
>         struct ath10k *ar =3D container_of(work, struct ath10k, restart_w=
ork);
>         int ret;
>
> -       reinit_completion(&ar->driver_recovery);
> -
>         set_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags);
>
>         /* Place a barrier to make sure the compiler doesn't reorder
> @@ -3733,7 +3731,6 @@ struct ath10k *ath10k_core_create(size_t priv_size,=
 struct device *dev,
>         init_completion(&ar->scan.completed);
>         init_completion(&ar->scan.on_channel);
>         init_completion(&ar->target_suspend);
> -       init_completion(&ar->driver_recovery);
>         init_completion(&ar->wow.wakeup_completed);
>
>         init_completion(&ar->install_key_done);
> diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireles=
s/ath/ath10k/core.h
> index 3e4d19289de1..74a1a6567bbb 100644
> --- a/drivers/net/wireless/ath/ath10k/core.h
> +++ b/drivers/net/wireless/ath/ath10k/core.h
> @@ -1061,7 +1061,6 @@ struct ath10k {
>         } hif;
>
>         struct completion target_suspend;
> -       struct completion driver_recovery;
>
>         const struct ath10k_hw_regs *regs;
>         const struct ath10k_hw_ce_regs *hw_ce_regs;
> diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless=
/ath/ath10k/mac.c
> index 576262d0ab6d..b79f12103d3a 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -8183,7 +8183,6 @@ static void ath10k_reconfig_complete(struct ieee802=
11_hw *hw,
>                 ath10k_info(ar, "device successfully recovered\n");
>                 ar->state =3D ATH10K_STATE_ON;
>                 ieee80211_wake_queues(ar->hw);
> -               complete(&ar->driver_recovery);
>
>                 if (ar->hw_params.hw_restart_disconnect) {
>                         list_for_each_entry(arvif, &ar->arvifs, list) {
> diff --git a/drivers/net/wireless/ath/ath10k/snoc.c b/drivers/net/wireles=
s/ath/ath10k/snoc.c
> index 8f171ab6f4de..1ec58ec1029b 100644
> --- a/drivers/net/wireless/ath/ath10k/snoc.c
> +++ b/drivers/net/wireless/ath/ath10k/snoc.c
> @@ -1916,10 +1916,10 @@ static void ath10k_snoc_remove(struct platform_de=
vice *pdev)
>
>         ath10k_dbg(ar, ATH10K_DBG_SNOC, "snoc remove\n");
>
> -       reinit_completion(&ar->driver_recovery);
> -
> -       if (test_bit(ATH10K_SNOC_FLAG_RECOVERY, &ar_snoc->flags))
> -               wait_for_completion_timeout(&ar->driver_recovery, 3 * HZ)=
;
> +       if (test_bit(ATH10K_SNOC_FLAG_RECOVERY, &ar_snoc->flags)) {
> +               cancel_work_sync(&ar->restart_work);
> +               cancel_delayed_work_sync(&ar->recovery_check_work);
> +       }
>
>         ath10k_snoc_free_resources(ar);
>  }
>
> --
> 2.34.1
>

