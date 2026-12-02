Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDB0606A31A
	for <ath10k@archiver.kernel.org>; Wed,  2 Dec 2026 09:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=my9JWQFJ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k+5Z+k5y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GY1W/5gP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yAGtxNS+5/HVtaSydWsS49IEqvsDJv7fyRiqPGTZ6dY=; b=my9JWQFJA3XpSt
	1veDdUhd7bjDpjoh/2NaQWiiFG3x9Wpe5mWq6TKbkvfNw1v/Z6MYjBA1x+eKW7yxoFn7abHj9LkpY
	ViNvElzM/bAzadpGn4hRGxCa+ebE7KnQJJqJRLrYXlnaFUHOYgwejJz8l2+xfA+2ngPuQe2T50dap
	mfi4dbYoqQqHWZWmPMhaGMPizyCCScElD9IKDAZcxQAl/4urv1P9vcm7r4PoBSb60ZFyJiv0UDdi1
	31iTdN8GETUz0Pt817gVvs7fCiIU1WjSHnfrqpwAaQLwa/D+zzHxkMT8Ge5AWld+RNmTjokpkBfCs
	C+Ukbrs/KVVgh37Va9RQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh1W-0000000Auxt-0xuL;
	Wed, 02 Dec 2026 09:53:14 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh1U-0000000AuxM-2Ps4
	for ath10k@lists.infradead.org;
	Wed, 02 Dec 2026 09:53:13 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p62G854743
	for <ath10k@lists.infradead.org>; Wed, 2 Dec 2026 09:53:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yAGtxNS+5/HVtaSydWsS49IEqvsDJv7fyRiqPGTZ6dY=; b=k+5Z+k5yfM6IzM8j
	1zxoIpIqLgk4jEHGYOZJQmGz1wQd8eBMIXr83w2PtXzvv17lkwADWLdYeeoMAaKH
	WJq+qvPhchFYwWT0XoAhid21Bs+7s8jXt78l8VSCQ+FT0aV/Wk2xQ/tp+Il+LbNT
	wetlsj1nPfD2u6BQ7FKMAWRi1habvAROYH+EPsJ/QXfVaOTqD+AZZkQ5hcTxxjj6
	MJMfTwhvpjfCfogY6w51yOrdCX+9BOIJjqWtbv2rPNPXudsCuGQK1cRk3UPiWVs7
	jrDsdfOitli6TsgCViBJI51EXV0N14Fmu7qZHgx3+i6G5nSSe9rgYYApKCsXMxR0
	iDydcg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyb0fk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 09:53:12 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93909014c85so542360185a.0
        for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 01:53:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796205191; cv=none;
        d=google.com; s=arc-20260327;
        b=UcT7p1nrQW1x7598haEDGPy49joCLTBVzinJYKmCbfkCIGPpf0oLyaVmVwP3N1vHuq
         ZmidyvvwE1UrPSr0eg3qZy5SLBOVwXX+SyS2T+UZRi+FE+t646vucQWh+TvZH4782S6k
         PmESVyJr0Yzf9mKJ1M4BEupbRfIuVW5arjJfVfaFgInZw7RyQliNCzKGZbJ6i+LRVV1K
         sDe+TFWYjfuB6rXGpZHdrWkm+R1Tb29Xr7gJ3moHpfOCP8Hjq91ae0swvMdifAMaamWv
         7Stz5/8fP6GB8BHk6nPq6JhWF/ccUni/cYf0W/TrkNDhe/XF2ivjCldcDA/4+5Ut76Kc
         mv2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yAGtxNS+5/HVtaSydWsS49IEqvsDJv7fyRiqPGTZ6dY=;
        fh=Srkzgq+non/D0inFY4p5Tzg4IpkcbMQqH8hoYhFLe74=;
        b=CbPVLZkfmWzZQwaqAKLFB7F+UlEg6TNBpPYhy0eGeAj+V3+nPtVZWVY2/g6+L2L2YT
         onc1PeVLb10p80XjFLwHcG3GlzeqBR+VoFISxTE6DzOpVzuQQZwzL4lBJMBw39Q0Hv9/
         1OB52TKq883Gg8RFYgO2Mhg+QCP5wpFSGclyQRWKO97LcrnZe3itNrr87JDNZNUF6pfW
         QkoNh9lsbuil4Op1je3vYZwSj8Wf8wWmDRMTeU1PZ5gQACenNIgeph06ujH2Srxgsbnt
         VZz5UT4s1Qzf3csXTQn8y3aZP345FQpN8nCy4kYnSXzwXHaIUgYS5RkwHOV2IpXgzlZ8
         wjvg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205191; x=1796809991; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yAGtxNS+5/HVtaSydWsS49IEqvsDJv7fyRiqPGTZ6dY=;
        b=GY1W/5gPyyPDwWHPhZxeUh4cBuaH/CU8007XcskWRJE67VABuhaQwhjC/n8qLdVywM
         jgIX6PiG/bvguD8qYnh43NnbsjChNPUfxLcvQuw939MwlWtCTtwEb4HhK22X3WShscY1
         E572dd+fk9qC0tuaOtKm5A8o6ZAKOFlBvcwk+228AqGXVvRnq1RbULNWcBhK3X1xd+mh
         9/sxZzQdoD5ij+1u491L1DSyNQsmI3i4HWX99nb0fKlOCD1iDCrnioFpZWdrT4krPEsp
         DOHPbaFelu7mhzVXVa+tITilngYP8EasfAmsplpsZmjNTUgWyowyHg/I94wWYtR6XYKK
         6l6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205191; x=1796809991;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yAGtxNS+5/HVtaSydWsS49IEqvsDJv7fyRiqPGTZ6dY=;
        b=eDGuaOQ5Pmz2K8YFUslUdVKV+L2q8AZlNKIcaLI1UGz3YkttDwr0Fog3QVpoj54Fec
         +Blk+swiu7VLUVhZz3B4D/tnsgENaVBki0W5kvfCVNYLH9mCk5a1tZLl2jrXC/S3Zxr9
         I8746O1RLhwLxMtwxqEscJR8SnV3d5J2NV5oG8ZfSkOtk71ZRupQ0GOR9lSNi35KQQOy
         pCRMefRNJ0RyeZCuG1LeFEdoXAoMhXHKlLwzo5VZh1YxyiaJGntf9m1HnNNSHtrEvKxc
         3b2caWbSSdKEOzgJQdkYPG0rjxG1GxpCS37YdfyLG42yB0Ph90DapnEHti8JM/bKS1ge
         4oMA==
X-Forwarded-Encrypted: i=1; AL+hErHLjs6DAcdQ8pTDbSgc5ERT4BdyEBOvvvJtegbXvODfM2YJzco1h9YwE7yumsdwyRbgcHXSIuQ=@lists.infradead.org
X-Gm-Message-State: APuU4Z9CQtXbVL68Y4j1B4ZN1oHABMfGNCMA2dqR6nx9yvLg5KX77EAf
	/bW4JcRSXjrYrWIyWc6hoUqL+HoV33ejIHKNolrFfK8xPv79a3GQS5FlPeAW0Dctil+hN29cxyL
	hzfd5jSZHwqVXscB170nx04DoRYPXnh7gEV3gOdXiowAV0RJ8oPnZQXyeDJhRRJSpnL23Pi1Ycb
	YmAYh9ggU7gT+mS85AL7dh4sbw6RKQsjgGI6bSeqs=
X-Gm-Gg: AZFdTZdtJnP6vdmHGXBekptc0p8ax/NEMHtdgGj3O4G6gpfm5P0p3XdptzJFdazJBCx
	nxfIAXr+wCcN/LSYbg5QJHMZ559ZZBUvhDDLArPvaM9Ya5qmhXqPLMBG5e2FUOOfIADL+47LF4N
	zRFp9ELzUsE/J/gRp1CdN3uOvFhgDCdUxzZUj3JYhIMR6omgy/z2APfJvEYaDa7CjOpZaDfi+go
	zOo3SDRIf6YAH18k2VxqKdLqwFA1y2IuNOfcT3pkkO5eYyk8bj35w6z8GniveoyePse7Gl3gqs=
X-Received: by 2002:a05:620a:1729:b0:948:48b8:6738 with SMTP id af79cd13be357-949ba823b91mr7007512885a.7.1796205190927;
        Wed, 02 Dec 2026 01:53:10 -0800 (PST)
X-Received: by 2002:a05:620a:1729:b0:948:48b8:6738 with SMTP id
 af79cd13be357-949ba823b91mr7007509885a.7.1796205190403; Wed, 02 Dec 2026
 01:53:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com> <20261201-recovery-v4-v5-2-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-2-f980968eec16@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:52:59 +0100
X-Gm-Features: Aa3M54pjOck9OKZ11VvcnvT-FOFfuHZ38MNcj8eg89sxjUi9atpKQrfjOhxb8Ww
Message-ID: <CAFEp6-3YFDWxgJM55GB9SG-F9hyViXOR418ytkALbhniS6EBgA@mail.gmail.com>
Subject: Re: [PATCH ath-next v5 02/12] wifi: ath10k: replace the recovery
 failure count with a single deadline
To: Kang Yang <kang.yang@oss.qualcomm.com>
Cc: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fea88 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=ax6m1U7qM5dQBN_O3KAA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX0irMgIiAxebb
 E1BxK8JYKllR3yvrfiZh/QoArkOiMv6XZkubDq6SmTj0DSAIwYcB+7ihL6NWJombeMVCyV66kAN
 3zJQLnlwInoxdxaFApMCJSEREBlOEHo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXzdpL/UC/4wGx
 S3aYwLsbIC+ByEEJL5KPs+AwpO3ERwrZrQ2aJ9HpXFuAzGCvOd4Y2WtTw5EjtiHzqnf80zW66CZ
 3Ya8XquSVezeLn1zJccKlOsCHIcMuCkk7HlyI3Yo36ufGlrXSljpoBddbwVZA/w0Eytj+PZ+irj
 j82yLxLkJI1Cjiz+0UA8prrrEkhsJNXqb/P8GxMfHyIkxTxqmfhLaVfu7atrrHZDCi8Ea80iW3L
 GoPjdilHEVFPgkVhV/7QgFLm3lqyMOSX+DtB3MmDsRQoI+ZsW2yaJqZXuF0Lr4yk9TZ2ep3WxnQ
 Kg6eDsOHvwDFP0aEXNXBeivZvXUTtQzbWM5rssbht88bvO2GPUR+vDMp3Tb/0MSlCYTQ/S+xhYr
 3whaZEEnYyLnSmb+AxkILn+ssdLLeNA3VhqtPuz/jN+fCmEoqE+UcAkZkmRw+F0W4NBrC2OtJ4G
 bq04XaqR6bnporlDPjw==
X-Proofpoint-ORIG-GUID: zgzoeVvoBoOYyhwITwdUTMbjhwlVNK6W
X-Proofpoint-GUID: zgzoeVvoBoOYyhwITwdUTMbjhwlVNK6W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_015312_629778_C16AEC50 
X-CRM114-Status: GOOD (  32.16  )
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
> The recovery monitor re-arms itself every ATH10K_RECOVERY_TIMEOUT_HZ
> (5 s) and counts the expirations in fail_cont_count, declaring the
> device WEDGED once the count reaches ATH10K_RECOVERY_MAX_FAIL_COUNT (4).
> Nothing restarts restart_work between those expirations, so the count
> only measures how long the single pending recovery has been running:
> 4 x 5 s =3D 20 s.
>
> Replace it with a one-shot delayed work armed by
> ath10k_core_start_recovery() for the full 20 s. If pending_recovery is
> still set when it fires, recovery did not complete and the device is
> marked WEDGED. The monitor is still cancelled when recovery completes
> or the device is stopped.
>
> In ath10k_reconfig_complete(), move cancel_delayed_work_sync() and
> the pending_recovery reset in front of the RESTARTED check. The monitor
> runs on its own timeline, so after an unsuccessful recovery the state
> has already been set to WEDGED and the monitor may still be scheduled.
> Cancelling it up front also pairs the monitor cancellation with the
> pending_recovery reset so neither can race with a late expiration.
>
> This drops fail_cont_count, its resets in ath10k_core_start_recovery(),
> ath10k_stop() and ath10k_reconfig_complete(), and the self re-arming.
> The time allowed for recovery to complete is unchanged.
>
> Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
> Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189
>
> Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/core.c | 24 ++++--------------------
>  drivers/net/wireless/ath/ath10k/core.h |  5 +----
>  drivers/net/wireless/ath/ath10k/mac.c  | 15 ++++++---------
>  3 files changed, 11 insertions(+), 33 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index ab461aaf5c01..b617066df652 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -2537,31 +2537,17 @@ static void ath10k_core_recovery_check_work(struc=
t work_struct *work)
>  {
>         struct ath10k *ar =3D container_of(work, struct ath10k,
>                                          recovery_check_work.work);
> -       int fail_count;
>
>         if (ar->state =3D=3D ATH10K_STATE_WEDGED)
>                 return;
>
> -       /*
> -        * Pure monitor: only ath10k_core_start_recovery() starts a fresh
> -        * cycle. Bail if there is nothing in flight.
> -        */
> +       /* Deadline monitor: bail if no recovery is in flight. */
>         if (!atomic_read(&ar->pending_recovery))
>                 return;
>
> -       /* Record the continuous recovery fail count when recovery is lat=
e. */
> -       fail_count =3D atomic_inc_return(&ar->fail_cont_count);
> -
> -       if (fail_count >=3D ATH10K_RECOVERY_MAX_FAIL_COUNT) {
> -               ath10k_err(ar, "consecutive fail %d times, will shutdown =
driver!",
> -                          fail_count);
> -               ar->state =3D ATH10K_STATE_WEDGED;
> -               return;
> -       }
> -
> -       /* Recovery still in flight; check again later. */
> -       queue_delayed_work(ar->workqueue_aux, &ar->recovery_check_work,
> -                          ATH10K_RECOVERY_TIMEOUT_HZ);
> +       ath10k_err(ar, "recovery did not complete in %u ms, will shutdown=
 driver!\n",
> +                  jiffies_to_msecs(ATH10K_RECOVERY_TIMEOUT_HZ));
> +       ar->state =3D ATH10K_STATE_WEDGED;
>  }
>
>  void ath10k_core_start_recovery(struct ath10k *ar)
> @@ -2574,8 +2560,6 @@ void ath10k_core_start_recovery(struct ath10k *ar)
>                 return;
>         ath10k_dbg(ar, ATH10K_DBG_BOOT, "total recovery count: %d",
>                    ++ar->recovery_count);
> -       /* Start a fresh failure budget; the last cycle may not have comp=
leted. */
> -       atomic_set(&ar->fail_cont_count, 0);
>         /* Arm the monitor first; restart_work may cancel it. */
>         queue_delayed_work(ar->workqueue_aux, &ar->recovery_check_work,
>                            ATH10K_RECOVERY_TIMEOUT_HZ);
> diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireles=
s/ath/ath10k/core.h
> index e8fcbef38ca6..2e100dd246e2 100644
> --- a/drivers/net/wireless/ath/ath10k/core.h
> +++ b/drivers/net/wireless/ath/ath10k/core.h
> @@ -87,8 +87,7 @@
>                                   IEEE80211_IFACE_SKIP_SDATA_NOT_IN_DRIVE=
R)
>  #define ATH10K_ITER_RESUME_FLAGS (IEEE80211_IFACE_ITER_RESUME_ALL |\
>                                   IEEE80211_IFACE_SKIP_SDATA_NOT_IN_DRIVE=
R)
> -#define ATH10K_RECOVERY_TIMEOUT_HZ                     (5 * HZ)
> -#define ATH10K_RECOVERY_MAX_FAIL_COUNT                 4
> +#define ATH10K_RECOVERY_TIMEOUT_HZ                     (20 * HZ)
>
>  struct ath10k;
>
> @@ -1213,8 +1212,6 @@ struct ath10k {
>
>         atomic_t pending_recovery;
>         unsigned int recovery_count;
> -       /* continuous recovery fail count */
> -       atomic_t fail_cont_count;
>
>         /* cycle count is reported twice for each visited channel during =
scan.
>          * access protected by data_lock
> diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless=
/ath/ath10k/mac.c
> index c224d3db10f6..a51eb070d987 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -5430,7 +5430,6 @@ static void ath10k_stop(struct ieee80211_hw *hw, bo=
ol suspend)
>         cancel_delayed_work_sync(&ar->recovery_check_work);
>
>         /* Works are cancelled; clear stale recovery state for next start=
. */
> -       atomic_set(&ar->fail_cont_count, 0);
>         atomic_set(&ar->pending_recovery, 0);
>  }
>
> @@ -8166,21 +8165,19 @@ static void ath10k_reconfig_complete(struct ieee8=
0211_hw *hw,
>
>         mutex_lock(&ar->conf_mutex);
>
> -       /* If device failed to restart it will be in a different state, e=
.g.
> +       /* Cancel the monitor first so it cannot wedge a recovered device=
. */
> +       cancel_delayed_work_sync(&ar->recovery_check_work);
> +       atomic_set(&ar->pending_recovery, 0);
> +
> +       /*
> +        * If device failed to restart it will be in a different state, e=
.g.
>          * ATH10K_STATE_WEDGED
>          */
>         if (ar->state =3D=3D ATH10K_STATE_RESTARTED) {
>                 ath10k_info(ar, "device successfully recovered\n");
>                 ar->state =3D ATH10K_STATE_ON;
>                 ieee80211_wake_queues(ar->hw);
> -
> -               /* Cancel the monitor first so it cannot bump the count a=
fter reset. */
> -               cancel_delayed_work_sync(&ar->recovery_check_work);
> -
> -               /* Clear recovery state. */
>                 complete(&ar->driver_recovery);
> -               atomic_set(&ar->fail_cont_count, 0);
> -               atomic_set(&ar->pending_recovery, 0);
>
>                 if (ar->hw_params.hw_restart_disconnect) {
>                         list_for_each_entry(arvif, &ar->arvifs, list) {
>
> --
> 2.34.1
>

