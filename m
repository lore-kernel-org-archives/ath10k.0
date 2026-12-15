Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738AE606A31F
	for <ath10k@archiver.kernel.org>; Tue, 15 Dec 2026 10:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wPpms7x1;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jJWCogIc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=La3ZyJ/T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cAlpFuaGXC4OHqYreP57H0s7vjf7lg93eGRaTJ/pqV4=; b=wPpms7x1xGZ2jf
	0x1zXRS4JfBMCAdTz/PNXwWa97oDQ1DgyoBPxtw/VNUZ4uaRKCmYqBtGksXqQlqfblNd/Wa8+0cIN
	hVsUBMfWr1TiZqTtSXrlIgO32v8NASY7tSP87kOoCfXDmSyVshIrUOA/8naVjI53Q1qf1MxOmf0p5
	LxkvcTULf9t+5n1P6/jVzvgcqLRVNE/ohq1Rbuj+LZ3RHDKW9QVjOUxwMZel8U1UPFY9qAj2udu+1
	qyGBv9gb/Y/hspaHdoVdrC1DanIPm65yQR2MMw+8/wml38mHJE/1A7yZPZh01peG5kD8PtkCKxwHa
	0fnLLVYrvk+9as03GO6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPwO-0000000ABgL-23oG;
	Tue, 15 Dec 2026 10:39:28 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPwM-0000000ABep-0Cem
	for ath10k@lists.infradead.org;
	Tue, 15 Dec 2026 10:39:28 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cuVb3917717
	for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 10:39:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cAlpFuaGXC4OHqYreP57H0s7vjf7lg93eGRaTJ/pqV4=; b=jJWCogIcUxiwSiJO
	Fwdk+DyJB9xJhgQazgIW4P+ExkL9dYwHycgHyg4MFiuiBMwHbn/NovQ2qrXQvSlk
	SX2XAjsEh7OV3pMDpF+y7RIaZBZqZwwZynO8cEmVN4lAo1Cz7IixPMCysSHey0j9
	90WaPjo0rFKkFcpy39DCKNh0D2SiBVut+QgjHEu5R6PqsHXMAwYtWEMYL62p/mus
	vDXkNd5TkZ4DjBzhB8gJgF05IXMPQRzUazlfuJ70AB460ua3Za0yRK99+wrazjMz
	8xyd+NlIPe+CHctFraVGoGLv2DKE11RkDFClBQYDje8AJbpza0GX9s+huWm+a/Pr
	AjAVTQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrv05-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 10:39:24 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b03c45677so127509985a.0
        for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 02:39:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797331164; cv=none;
        d=google.com; s=arc-20260327;
        b=gz5WBojID2GdORmxCOHYgGAD1oo60+gx2umUh/JYDYl68hwGxdV4JYsLbj7XHh40Wr
         dTJhq3GFPBFy4lXt+D2mUhXcV0DqUh0vekodHYAkHKPWfW04kdLiffNCSG0Ie8TPqJeE
         NScCqJD/6221myxXcBpS44poaWDfIOadI1Q+37G95gC+meu/+fOB2/gWMU1oLqAKWgk4
         rhxTzHO+PQe9VFE5++4ktkxLYchVlNz7Omd+ssUes+xN+QWtRWA+MWlUKVd7JX2r29MJ
         kjnGoMsc+sgJGVNZoLrn6gR/OptVGobe9/RZRN9nKCUzS2Ij8IFkCqSB3HpYg5N/LJFH
         b39Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cAlpFuaGXC4OHqYreP57H0s7vjf7lg93eGRaTJ/pqV4=;
        fh=BrxTeMv8DacsM9OqJ12w72Vhs/3ANQh4Jq3v3qWYpFU=;
        b=falDUgtfNoLwIrEaerp6BT0sQY9MZo9+ZYThBO6eq5cCkASxKVsa9Uzo2xL/dEX1BF
         PpnM1cqwf0LQwRhC2xpectgWd2jDrWnu64esf/EMHcIJSZSibh6v7USNdB+PJifHUV0O
         rPpAII0if7NF2gti7P95oiy2OdyRs7ObBILimZCQQuWo2wD3YZQovWA7hS90J+9bv2BJ
         mG7Jv+ALYgEgrjH5j1+Jg4qVMQC8u5XRQvVrB0cFyLbuVWBSASZWzx4w3rp397Mb4/Ey
         2GXfcWohhBoInCRSJPZKgsjFELfXz0+Kn5HAb8Jb5ADVQ9Rc8D/hNR6TRf7SrjlDILJB
         Uw+A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331164; x=1797935964; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cAlpFuaGXC4OHqYreP57H0s7vjf7lg93eGRaTJ/pqV4=;
        b=La3ZyJ/TKDJWQv0c4NIwsJatTJGermwfxl67w4oj/eP3QdstCylSw1t+twgUwEry9Z
         9KeCBS47SOF8/7Wi5O5WHjQsi6WwyyeuAc+JPESnqdKUtCTxd93zQx6XHHyvZyNLxcm1
         Qj+SFrD7axQmIAOdgMbEBsoUZ2owqW1NTUtjYqxEvTNaxp/evT3s+XDDcB/k4HsGZn5n
         pX3qiP3pr72AH8kLqD1YrO1sqSpjLIM/uqBCko0cU3YbcKUlijg3dyenckGVMpLlQQiq
         nXSdlS0rvijONxWXh4UsX4Y0hExYo7ZPrS+RYHyUkRKtGyDMTsssdv7WnhMLiOjSVzlP
         FdSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331164; x=1797935964;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cAlpFuaGXC4OHqYreP57H0s7vjf7lg93eGRaTJ/pqV4=;
        b=mn8RcOt1A4+mQbM2AleMB0Ayfm8Vt+rzs3glQbyVZ+BNV011FO5SyY9Q4IOT8QBHac
         iiZPzhY6tBE0Oa1nPz9onJ++XFxB5FRO3jRJsaaWAqxCyeBvdMYS6uOwRbeG966ZD1fq
         hDpVe15vUFOBIvJy+nNZmD8rV1+CBeuUZWiqoHUQewVwEis7wlXIpct0a/pXpvb5vJ5e
         dn1duIkUywz4eFEd26dSYM91ESyfyNsRNlAsuhkivkr9uyqKpDve3we1MlpN6kfcTZsP
         W2oqD5jNRo2a5uvEvMxdi7G1eR5xePPT1SDux6Do+u4XsueuQ1i17+WX34DuhpfGOQBu
         3+Uw==
X-Forwarded-Encrypted: i=1; AL+hErECsQ1c0btR0gWijbW9Hxm22l/EDs9cYWMV+VlpoZSrE2D6ZSv43sKDy26UiX6HKQP9sc1zvrU=@lists.infradead.org
X-Gm-Message-State: AB4q+uHqxEW+1B/T2+FqODNgCFZ217PGsi+8/EJZgvGwzOl3miOMvEGc
	viY9KbfumwO3201X2d+om2fbiWYj/CuY8hsNo+xJYGEZrxrGA8DHP6v4tlm9/HAE6mkyaftIFRK
	ybMbMX+QT1e6s05uFKzPZPgfN1h+qAPrVEsqDebAk9/1Yy4cxWQ+Hula+82SzptepGow5N1nfof
	BcleQeITRq0RlZ2t39xbYNB/F+YtJmIEN+P3VQcns=
X-Gm-Gg: AZFdTZcl/0qSKV9ptnP+Q6bIfKb12lnICp3KEIb/BiONP/j6wEo1h0ON8Fgdx7TrJPA
	TWembplJz7C1FIUvEDiuLOIVo5XbUU+iMINyGhUJSrvyKg5Ic0xxkuzyB3+fRADeHbMS9AFGTCx
	7Gly9BiSMzzIfXvJLsE0WrHKEibuv3TDk4S7rNUqjHlQ2jhIu6lx7f5taSxzoBQAyE78dtAiCIi
	IhOqfESuH554lJ3ZEQCHv+qZgaFxvHIAF3w6dX/SObMy4D5YwqRDbYGj0Rv6st6jTF5gOMy4GHb
	/FkSFM77v4L4dR3Pj+m/TKJEhbWHFT69M26BgGU=
X-Received: by 2002:a05:620a:7116:b0:93e:6068:7e8d with SMTP id af79cd13be357-94b00135617mr1735810785a.10.1797331164310;
        Tue, 15 Dec 2026 02:39:24 -0800 (PST)
X-Received: by 2002:a05:620a:7116:b0:93e:6068:7e8d with SMTP id
 af79cd13be357-94b00135617mr1735781685a.10.1797331158224; Tue, 15 Dec 2026
 02:39:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261114090737.64348-1-tomaspaukrt@email.cz> <20261114090737.64348-2-tomaspaukrt@email.cz>
In-Reply-To: <20261114090737.64348-2-tomaspaukrt@email.cz>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:39:07 +0100
X-Gm-Features: Aa3M54pMq9IxUU_eUgwCEvI_cLih_hVff1gD_luh5J02xpfrY5p18mfpNcuEABc
Message-ID: <CAFEp6-0TUWO0=ryqu2r7bC8nGY0e4qA1g99WJY-C8L67nh1wEw@mail.gmail.com>
Subject: Re: [PATCH ath-next 1/6] wifi: ath10k: usb: fix group key installation
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: qsxc0PgfWgqAHCmlfQltgJWf-lBeL27v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX0ProKhnlqcsi
 CAf3WAJrU6hfUD2yeIGP9Kv3BV3MjZRHw53wT9hSWB2NR9NUM8qEkTS3f3y6xhjsinVz7ReFdb2
 oojKAxwDBKTHN7mZRdxmqrSdTcJa1wQ=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2118dc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=etE_Ejn8C2s88I5G_8cA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX6dVpnortbs7w
 vStOoRmWoPFBwMdWxdTODi19bKHdPjN/kR4DypzdLGwv5bQGUFu/sjSkLrUxAPdv5YeCuPZ8T8M
 +diwVTTF1qEXePxEGFel5Il/idtVTTcxRZbRWtTG4+lL9fceVeIDDGyGE5ikpiMo6xucXz1aGWS
 c4IWbjtJVTUXM1Su3tm0AHV2spvxpuSj1JOb2XIJLJap/muMDt0DhvpoGbTDa8PVCGHrrn128AG
 xdhs06grnkIUZr2tc3qCgaBaj4Ax+M32Ad5wwqMi582qu+wVlLYdraJnYjFtr/cqyO5voVTRsN0
 eDn+yDTz0xJxuY2LKnfA0nM9Hn9uqUhHXL1GAY40exhKLNgM+HOj/JeiQC4DCB0rmry83piyikX
 Bqj7gI2EDy4snw6FFhJx9RBckHDJyw==
X-Proofpoint-ORIG-GUID: qsxc0PgfWgqAHCmlfQltgJWf-lBeL27v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 spamscore=0 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_023926_212847_82D85E21 
X-CRM114-Status: GOOD (  20.76  )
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

Hi Tomas,

On Sat, Nov 14, 2026 at 10:09=E2=80=AFAM Tomas Paukrt <tomaspaukrt@email.cz=
> wrote:
>
> ath10k_install_key() waits for install_key_done, which is completed by
> the HTT security indication. The firmware of QCA9377 USB devices sends
> this indication for pairwise keys only, so the installation of a group
> key times out after 3 seconds and a station cannot connect to a
> protected network:
>
>   usb 1-1.1: failed to install key for vdev 0 peer c4:93:00:3b:6c:f9: -11=
0
>   wlan0: failed to set key (2, ff:ff:ff:ff:ff:ff) to hardware (-110)
>
> The firmware does send WMI_VDEV_INSTALL_KEY_COMPLETE_EVENTID for every
> key, so complete the key installation on this event for USB devices.
> The other buses are not changed.

So given the discussion, is your plan to send a new bus agnostic
version of this patch?

Regards,
Loic

>
> Tested-on: QCA9377 hw1.1 USB 0.0.0.111
> Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
> ---
>  drivers/net/wireless/ath/ath10k/wmi.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless=
/ath/ath10k/wmi.c
> index e57588c19c80..7d43a23017aa 100644
> --- a/drivers/net/wireless/ath/ath10k/wmi.c
> +++ b/drivers/net/wireless/ath/ath10k/wmi.c
> @@ -5339,6 +5339,10 @@ void ath10k_wmi_event_vdev_install_key_complete(st=
ruct ath10k *ar,
>                                                 struct sk_buff *skb)
>  {
>         ath10k_dbg(ar, ATH10K_DBG_WMI, "WMI_VDEV_INSTALL_KEY_COMPLETE_EVE=
NTID\n");
> +
> +       /* the USB firmware sends no HTT security indication for group ke=
ys */
> +       if (ar->hif.bus =3D=3D ATH10K_BUS_USB)
> +               complete(&ar->install_key_done);
>  }
>
>  void ath10k_wmi_event_inst_rssi_stats(struct ath10k *ar, struct sk_buff =
*skb)
> --
> 2.43.0
>
>

