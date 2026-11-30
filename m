Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB3F606A325
	for <ath10k@archiver.kernel.org>; Mon, 30 Nov 2026 13:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YqRzGDIM;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nfKS5nrC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DzmpHer7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=usrq30Fs8UTrRX4YCPwQajLdRzDnux4lo8xiZhiev6o=; b=YqRzGDIMK+gGeI
	mcEluArsqJWgCTwsW+PxaRSMnhRypP0Jayr/ki/4USg+6biqD91OWTXpNKp1BOeLyJNrNiSV9JjsF
	pXoGxbV6H4r4nUltnl/Gm7Dx61X8dYfTfIDikZZq1jONaHqhQELbk3tzTfsY7z9Dtii5mxInPib1d
	0hJFKimSvdz94zU2Q/M2qovB6lIBb5325rwhi24hxliQPNMFKZh4Ndytw5utrQIFz8ZKEoQNHXA1s
	wsTPj0UoHU+5xqRAGw0kw1AiFT1gdN0tWSPd9vqeCeUe3jqrLqodaGj9awg77dwSUSBhP7yYrW7xs
	F/lm9L8pOw7e6tMBdEnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1GB-00000004g5h-2syV;
	Mon, 30 Nov 2026 13:17:35 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1G8-00000004g4p-2cBi
	for ath10k@lists.infradead.org;
	Mon, 30 Nov 2026 13:17:33 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8Icv2764080
	for <ath10k@lists.infradead.org>; Mon, 30 Nov 2026 13:17:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	usrq30Fs8UTrRX4YCPwQajLdRzDnux4lo8xiZhiev6o=; b=nfKS5nrCxYcqGutp
	xeAW5il1IuuokrKA3uGY1CDM8aTn/Z4lVV7uUuprl/0nJFDPAnBrR4SgqhXnZoCO
	BvsRiSAMmb46cjatdWhRsaM1iiky/uTsOmoux75F7rBdlrm/nY0gHYNY7NvcPD3b
	tmRJvBbHrRMRIF4Yu409xTUYDCSuuTPGyVPgOxGFSeXRg7J4zh/hMaJWDvijFCu/
	KFzehvA3EFQa0SWAxyadBFiUFIFVqWLNaLWOx+4wfTC1ZRnaiiV4rusSDocMb+rD
	FX0WjgAUwgHjt9mVRCK4zVEcLnrjj/rm5DiMZaZFGJcrwKFST6ueECPLuN1aORIv
	8qwC7Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95nds4su-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Mon, 30 Nov 2026 13:17:32 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-934963b2bc0so1781900185a.3
        for <ath10k@lists.infradead.org>; Mon, 30 Nov 2026 05:17:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796044651; cv=none;
        d=google.com; s=arc-20260327;
        b=LaJQDn+3xfKUODzL0T4e5Dphud+BJ/eJP9z+23RVUYO6dPDLXDbPWCFZZNdRFCZVBd
         1l/gUcv1AcHmFi48+VnSKCSAcpfPct64u1rGleyPdCYHEWm8yX/p/Ik3smzxVB13s33p
         pNJ95qJa3oXneOf4yBgbJWo6p5MRO+JFI11noclsCtfi/7XSi3hNbdPyRZP3PdZ+2kdu
         of/1DdFSEkrz+j9Q/TdNhMi1U8LeV6v9uKUTJybyz4UCHhZxF2w4D1CZlkz66kc4wpTH
         twZJ0mgzL7E2U0PeVarEvsV7gIFzLIzUBHUFlpAba7crVnFL6wjMdKZgIg2/P1DULADi
         Dv7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=usrq30Fs8UTrRX4YCPwQajLdRzDnux4lo8xiZhiev6o=;
        fh=zq51/HECkJcoprshu0qk1oKT3XFrPnI5A4G/JTZtIM8=;
        b=H76iOdQEHl1A1D33EmS6ka4q73awwJT0m71b/4RwfTrAqVq65rjmvH6XiD/wD5FlUo
         BaXIXYvwwMvDsPAishHE2XYgYiR1BXlspnxs4ZYINKGdcvCL1EuFw2cTOwqLWzIKhSzd
         o4QT9iXq85NYAHOqzsjfWplCNT4L6FI62oBX8MTa+btz+JrmywlTwAwsGSkWMKjJztTN
         I5zcNLVT4rTsvjnr4gVwWNV3zPC1TCh6lTs2+wFeVnImCfuD9HHT76N0A5xV2WKHVS+k
         P+YhgDk5S0gSREl8qc3PW0MsDw1cP8UgmYJEhrLyBiYQEMtfetUNhaC0V1X7H1zHqbuy
         lEZg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796044651; x=1796649451; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=usrq30Fs8UTrRX4YCPwQajLdRzDnux4lo8xiZhiev6o=;
        b=DzmpHer785sKFUIfxyH3WNdXgCIyXaAlNgYIrJ5xQEhkVietXzCbPlIYgZtoSZ4Znj
         S265h+Zyll4sPEjN1ZD27G57OH210kszMsRL8XW0RpkgcCA52U8jiVlv9/hXtA5A5cjz
         e/gWfILA5Ooo4SQMIwZ3JiapkMCdznjzBUENTxSisoZG36A+d6karNiInlRdywwAFTBu
         wuqV9Jo2QC0aibeepIE+UxrSCJAply1eet2sCZILP+3p8qqJgrElccLEdwVVQA1ys75Y
         t5sbtY5G2hTdg94Q1J1GdBmf7NSRL5P+kPI9W1QVaJuD5k6rR61TI9fVAotZFp4J9lni
         Wj3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044651; x=1796649451;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=usrq30Fs8UTrRX4YCPwQajLdRzDnux4lo8xiZhiev6o=;
        b=eWT7FNGrMBE2rJkQsQLY57sDRgzdpNucumswtv3PwIKUQ7oyXHTa2Gd/DobVm6iArm
         KiFglDQY6Fh0WVKx8WI8Ym0VGUTJNsd6vYhSFqOXBkJO8u4N2l04+P1DSKJU6sZHt2Q7
         +HK0bsXTx521xRh7c6+3JpGTjVJMfBYaHnqWN8LWYhL5rWjI6JzrGvK9+RRbGrSpVJGG
         yq1DAj0k/hevxZHlQH4iNqtE6NLVyA9UP0D5mWF563IQw9DmZNIlODeXlE7d7FW2iIkS
         82INMzv5djv0uwujTbeDMg5phsGx/9byjmqLuHwUwkCGXFCedgXRoNNmQ/QR8jaT1aLK
         tvIA==
X-Forwarded-Encrypted: i=1; AL+hErGIpQmVv+bvDJfAZq4i/UdRLBUFgk5sXSpWNePhefrBqb/qiX14/zx4tF3DB1LiL9CuJLqF6bQ=@lists.infradead.org
X-Gm-Message-State: APuU4Z8Ve+B5gb7O9F/18fmtYq1L6nQhh8jkHXxXMWp9AGGA0B/EW/BJ
	ueHNVUfH5UyHvExDFYcHIsUj34JaSOX9yN/WY0wArrDvzw8/EcICMMdJHZfIfiobsETzWe8Zz3K
	veJ0TMx2M7Ey/oo/zwfHvGSCOmgzSs5rNOipH9eIHYb3oUJPe5xyDx4GpAqff8TiwSl4kpkEeaI
	lsFh5zdMFZxcGs3lTDLQIMVCLxdSzelZ3tZNbypeg=
X-Gm-Gg: AZFdTZeIjf/Zo8zvRWB5ATM1dBNyrsTh3HP/AlDYu1ywFyMuAe6o1bEDMv6pQIPjKBx
	ycNugvh9gJ5Q7vXb0MyH+M4lwjxX0j9DnQ2rVvWZK3cXvdUlxKgwtQ7HPp3S8D4VOZcjnJ97zX/
	WY8GPqE6QueUS4AfSi8Rug0uWt4dJmIeq1ZADo1yKQFQsdp+Ciaj/RgejG00kJONWUgFx66/Er5
	8AA9h4IW/JMQTkq3Zdfyc4iFoVEIiYbjuS3BFtzBcE/hs1o9+JIp1dw4rrjlz5nOAnAJ3xv7ePn
X-Received: by 2002:a05:620a:3188:b0:93f:2ab9:729e with SMTP id af79cd13be357-949ba9c6ceamr6228031285a.21.1796044650912;
        Mon, 30 Nov 2026 05:17:30 -0800 (PST)
X-Received: by 2002:a05:620a:3188:b0:93f:2ab9:729e with SMTP id
 af79cd13be357-949ba9c6ceamr6228026285a.21.1796044650417; Mon, 30 Nov 2026
 05:17:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128-ath10k-txbf-disassoc-v1-1-c714edd639a3@gmail.com>
In-Reply-To: <20261128-ath10k-txbf-disassoc-v1-1-c714edd639a3@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:17:19 +0100
X-Gm-Features: Aa3M54o_WMhwtOHTNSUhZbqIBMXL787PezSGS4MfdH2whoq2N8dWISf9sAtSV9I
Message-ID: <CAFEp6-300iBgFAuwbaxBw54TUJYEBcRJCEsFxCHJL5xGCPHgAQ@mail.gmail.com>
Subject: Re: [PATCH] wifi: ath10k: reset TXBF before taking the vdev down on disassoc
To: orelmz@gmail.com
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, "Claude Opus 5.5" <noreply@anthropic.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d776c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=6gl_cCoBAAAA:8
 a=EUspDBNiAAAA:8 a=GllRVeD-5v2iYusv2HoA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=Bor9z-CvbNo2M6AZn8_k:22
X-Proofpoint-GUID: B8PiD0Y7_LIr6dGkf57k5FQpDw_rSQYC
X-Proofpoint-ORIG-GUID: B8PiD0Y7_LIr6dGkf57k5FQpDw_rSQYC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MiBTYWx0ZWRfXzpjr54+d5ECM
 VZbbi8RHnmUsACz4W2aie52FcWuajzLGdIdtmBq7HbMsuz1PDYih5JkzIHjzgeVZ0kG7DdCCs/l
 tc6UPc4Ky1AD2/aQDGmE1yjXYF9ftCA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MiBTYWx0ZWRfX3MqNATeuN+Ca
 Cd3FyiG9nPL8+StAGVHSFIXEoY1IS9NGrn352UC/FJxSr/WyLkiapubfmAgO7tI2nG9d4TgKczp
 Aui+xUnDowUH1LHlmXn9g80EXF7ye6y+3WlobA5n5QJDBGVmyvbeDIW5AkOHEEJCq4C7CP/1DbP
 zqVWlBZnUhVBt5oIyojp1kOSabZrwXmaDO10RvxAb7J+UcLJLNvU30vtEnPxykMS6Td4eY3DW4e
 czb7dRbYXoKcuc5a7rnAwVAmnNd53L7fJoeik7AaFO5LQuOGxnLBGXpG75nLHpgcyFtbAJtkgbn
 Xuq931Z0boWiYWrJf0MRxXVoTrM0kkDw/eHGE1OjMy61/MUXaUFUk24Uhr+bYV5dGz0JU7wsTS/
 J9E1nP0k5QdSV75c3wtAGD/UN587rKDbcXRGVphyvOVbNkgqBQl7D48F3ldZl1NgMhuE/DQp2JG
 4BA+cZMEnVZiprrf1Gw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300052
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_051732_668552_DBCA1B89 
X-CRM114-Status: GOOD (  26.45  )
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

On Sat, Nov 28, 2026 at 9:30=E2=80=AFPM Orel Fichman via B4 Relay
<devnull+orelmz.gmail.com@kernel.org> wrote:
>
> From: Orel Fichman <orelmz@gmail.com>
>
> On WCN3990 with firmware WLAN.HL.1.0.1 (SDM630, Nokia 6.1), every
> disconnect crashes the WLAN firmware, which takes the modem down with
> it:
>
>   qcom-q6v5-mss 4080000.remoteproc: fatal error received: err_qdi.c:459:E=
X:wlan_process:1:WLAN RT:3082:PC=3Db00c9af4
>
> ath10k_bss_disassoc() resets the TXBF vdev param after
> ath10k_wmi_vdev_down(), and this firmware does not cope with TXBF being
> changed on a vdev that is down. Reset it first and only then bring the
> vdev down. A failed reset no longer skips the rest of the teardown.
>
> The crash was tracked down and the fix written with the help of Claude,
> an AI assistant, in an interactive debugging session on the device.
>
> Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.1.0.1.c2-00717-QCAHLSWMTPLZ-1
>
> Co-authored-by: Claude Opus 5.5 <noreply@anthropic.com>
> Signed-off-by: Orel Fichman <orelmz@gmail.com>

This looks reasonable to me:

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
> Tested by disconnecting/reconnecting and toggling the radio repeatedly:
> the firmware crashed on every disconnect before this change and never
> after it.
> Only tested on WCN3990; on other chips this just moves an existing vdev p=
aram update ahead of vdev down.
> ---
>  drivers/net/wireless/ath/ath10k/mac.c | 15 ++++++++-------
>  1 file changed, 8 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless=
/ath/ath10k/mac.c
> index 8e604697d..fe9e7c20f 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -3198,6 +3198,14 @@ static void ath10k_bss_disassoc(struct ieee80211_h=
w *hw,
>         ath10k_dbg(ar, ATH10K_DBG_MAC, "mac vdev %i disassoc bssid %pM\n"=
,
>                    arvif->vdev_id, arvif->bssid);
>
> +       /* Some firmware (e.g. WCN3990 WLAN.HL.1.0.1) crashes if TXBF is
> +        * changed on a vdev that is down, so reset it first.
> +        */
> +       ret =3D ath10k_mac_vif_recalc_txbf(ar, vif, vht_cap);
> +       if (ret)
> +               ath10k_warn(ar, "failed to recalc txbf for vdev %i: %d\n"=
,
> +                           arvif->vdev_id, ret);
> +
>         ret =3D ath10k_wmi_vdev_down(ar, arvif->vdev_id);
>         if (ret)
>                 ath10k_warn(ar, "failed to down vdev %i: %d\n",
> @@ -3205,13 +3213,6 @@ static void ath10k_bss_disassoc(struct ieee80211_h=
w *hw,
>
>         arvif->def_wep_key_idx =3D -1;
>
> -       ret =3D ath10k_mac_vif_recalc_txbf(ar, vif, vht_cap);
> -       if (ret) {
> -               ath10k_warn(ar, "failed to recalc txbf for vdev %i: %d\n"=
,
> -                           arvif->vdev_id, ret);
> -               return;
> -       }
> -
>         arvif->is_up =3D false;
>
>         ath10k_mac_txpower_recalc(ar);
>
> ---
> base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
> change-id: 20261128-ath10k-txbf-disassoc-e2dd51ea42cd
>
> Best regards,
> --
> Orel Fichman <orelmz@gmail.com>
>
>

