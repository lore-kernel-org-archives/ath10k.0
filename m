Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3815E606A31A
	for <ath10k@archiver.kernel.org>; Tue,  1 Dec 2026 18:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J6qKurMU;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oq8MYFgY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=guPmpQDf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6xsVRvB+REtZHdhZ7qpO2yixRXWVvx+h5Z1izxrQteo=; b=J6qKurMUBr+D0z
	SXm7sKkViAMZ8Dr5EyOoyru0x0rF/UNpCF6KYxoGzyZ0VkwVl0LOP//Ohr1fWLcSMka9ijfkST04i
	nkBuqK+5YlGR1Q2LZI6OOc3OP3Fm9X2SrVJtOO/FfVZsdEoaHsfAlR1atVxPTKd/eDfB0HoBfbSmb
	I7UlksKogHIr3GniVL4B738p4ip8MhjK/HMM+gTHdaZ4fSgvOQSlu1C7YJ4mNgoA9vCNv/xTIEYgM
	WVVX0lzoor2OBsX+7Gyj2YrsNCUc/Aoip28wHpYsF3skRb0A+bXfNnbUxezJNljtkysbiqTTxgMeH
	3Zh/GqNVzUs3q4Khhsow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSRD-000000093Gn-3eCx;
	Tue, 01 Dec 2026 18:18:47 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSRA-000000093G5-0tX4
	for ath10k@lists.infradead.org;
	Tue, 01 Dec 2026 18:18:46 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7VUr283839
	for <ath10k@lists.infradead.org>; Tue, 1 Dec 2026 18:18:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6xsVRvB+REtZHdhZ7qpO2yixRXWVvx+h5Z1izxrQteo=; b=oq8MYFgY3nzqZzJm
	YN7aoULxdFrwOWifybbMjpfU+yh4FJ5DET3+0n8TgP7uKn1m8vD0brMF0S1Y0/Oz
	ZVrdYknzluwX4e432KXPqDnZiSWsTRprzAJxt3+YEftOVoSzjtMKuJt52JpRpf+Y
	WHeus5LwYEhE8PHYZio0hCN/Y5/XQoBI1HE4F0SGW7twePx4nSAmB6bxINJFewGc
	9EcAkgYBctZH0IA0IqO/Eq/BWuUJoXsCg7941HeRoUpQYhUsI/JeXRdbE79OJQ8z
	aQfqkFIhLvkkT1NppUW3UtbkKwK2HkRCL9vK6VrBr9nHPj9dMG4sH8KaVhljdDfK
	r58GzQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng2nxf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 18:18:43 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso17824163eec.0
        for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 10:18:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796149123; x=1796753923; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6xsVRvB+REtZHdhZ7qpO2yixRXWVvx+h5Z1izxrQteo=;
        b=guPmpQDfXAFU4Th4NcEZCz1o5YZE+gjUdKiDVzQz3un0GpotpJTM8uU0YClDdyWXfT
         kEGO27HPM0xl3sii6xZVIrxHZ4l2ymdP+B7zeY+XfsrC5XriYAoyHbgZBBggC9SfxRQw
         8ONZ6cEJZKe1ESlASCnLpuZtymeIbZsAXnQqsV+Ev9kQYlx/uG2Jf6fjH7wQinB74Ln4
         CPm3tWvFw0HyjREX3HqJgHbmZoVELeu7ZcaiQZwIrX7wWjIrHpG7OZlJYs6/9H/ltsC8
         WIIQVNdrCvXt02QBB6aXd5PVUCRojKAPvdsOr0RnFobDeH8q1daFFV+6tXkjhR3YFRsg
         MW3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149123; x=1796753923;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xsVRvB+REtZHdhZ7qpO2yixRXWVvx+h5Z1izxrQteo=;
        b=WcydvHkj9vLN6qxrW37uIbaKI+M9j0DyovrgNQ6kNJhPmdLpchasnTVbTp+EXs/3em
         GfLWjSgBzdttV2Jz6G4DPJ8qq68otoO+3QJPu2hG5BicJFtLxQKHLMhNwlbT3Ky1oQj+
         ax/S8JpPoandEXWC8vkUwOtPK8sJLAWKp+qeQy2XyE5ZdDhnbhqms63UetwDL2l4EUrN
         c4amJk9wi+tH5mvlNoph0eRnFuw2xC5iRzvf1RvorLp74PGBkLPi9GsZHbvsyWY/jqGI
         ZG3GifeoYtQOrx23By0C4/pXD+iGrPV14iBQPW4qv2EuGV2oQ9+W49/Y6YRES91L69pb
         tUFA==
X-Forwarded-Encrypted: i=1; AL+hErGE15nPu6UHzZHaVQXgce9W5IEaalNHqkeMnQl7e5pMBf9vdqPNIFotV0rufdiC1Te8uEACs0Q=@lists.infradead.org
X-Gm-Message-State: APuU4Z/Hl3zYJLYsO3a8uJb9BNM4HWSg7AP6MY+0qQAD7+07Q3T9PTwB
	d0pqXE676vrK5KpdC3y84+le0tBN4oHMdAKiVogX3VrV2YmLIhE8kK13FpTAEvhrfaI+R7Cv8Dk
	8Z5Oqh5JfsCZ1twN96lVQuKeKcTqDClWWON9t0S0x1iri2w12RjS3p4Z44PSISYMZDS0uMs5c
X-Gm-Gg: AZFdTZdQXOGGIGsBqnXBB5W9woylE36UDBnsx199lGZQ6Ov6iTRaH7jgQKdBidTeMQ2
	p7cdxul0oXA1Ut203tydjsYp5SWOjx6e8mq5U05FeFtUU3Gjr91469UKGZOLYfx9HUSwg4kcVit
	jr+IzIkRleqIZlE6OzuZ+bx1kyFC8HdL5ExEEjxAqp1XNLx17XbfXrPp7FdnkBmH9sz0s4t0Ev5
	/YYRituo+684V3s5B02AmYhjIJddqGBwtOSr9jMas0HCRqj42x50PONp/3ZmnhfrIBQT7sGCV5/
	1YPnj7b+4THGWsDpkSBgpjvBYvuXUS0buaN8gvNJKQ5XDm42QV9rPjg/Ugn8fexkzMIF82dJNws
	C8+3gPF9kQHlYSC6UfPQS3+61XgrtUfwCfWd1kZ+GXQGkt6plsaGT9kTbnbaq3VjJOylLUVYIqU
	iSOo6miVH7EjorGgLeTqQp552bqFr8rBuR
X-Received: by 2002:a05:693c:6010:b0:382:105f:e7e with SMTP id 5a478bee46e88-3857170e441mr44271962eec.36.1796149122689;
        Tue, 01 Dec 2026 10:18:42 -0800 (PST)
X-Received: by 2002:a05:693c:6010:b0:382:105f:e7e with SMTP id 5a478bee46e88-3857170e441mr44271930eec.36.1796149122045;
        Tue, 01 Dec 2026 10:18:42 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm118260538eec.14.2026.12.01.10.18.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 10:18:41 -0800 (PST)
Message-ID: <fe142d02-5414-443e-9c9b-9e37361d3d10@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:18:40 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] wifi: ath10k: reset TXBF before taking the vdev down on
 disassoc
To: orelmz@gmail.com, Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        "Claude Opus 5.5" <noreply@anthropic.com>
References: <20261128-ath10k-txbf-disassoc-v1-1-c714edd639a3@gmail.com>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261128-ath10k-txbf-disassoc-v1-1-c714edd639a3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: TNXDBL-ESPEK0aq3DcvnkvtF8FC_Es1e
X-Proofpoint-GUID: TNXDBL-ESPEK0aq3DcvnkvtF8FC_Es1e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MiBTYWx0ZWRfX5i87l8581UTt
 68mdZjI6j4q/MbzOdXzy+FiAcYO6lPcaVuq9QaM8m0LzKDVumsQWzqH7r+wikJmh32Xko7V9t8O
 9dVYtOCzWxB9V4/w8MX3ao19OfbgPypeXVzqYThze5C1kKq+jJG1GCaeB6pAxyREJ/QXfF0SKAT
 lG5j010uPeKDOzyvSWFNj+q9JtOvxFjzQc5BXi/vnJ6CuHs8d+Wi+HQ0l+Dm4/D7qb/u8OYaUND
 kIt6Fwnkv7U0nYgZB/NYVNaOS7s6mM/Hh5a3KUDkezgA7S0RDtm4J8knUizA/0s3MlU6f7Uf/g1
 g9e2EWJA6xjf2TAialRh6o9XBD6GPU89aB6DWUMUR3yGUVTvrGUIHpJoP8s1+5/5+cwfGmNAJw8
 YXNeSUeY7JZPy7DZY/Cn6rDsSCOOnz59iw42SiiC/6T00XnfFBmCvscV38ZCZss0XOMIoRiPIqT
 JVyqLf0iq3UuxxsXkAQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MiBTYWx0ZWRfXxu4POkNFE0Jo
 z4lhGha3fLmrVT8oZrWfRkKAHWeaUarRlf+FWYnmzd3BnZbRqwhh0Aea/66rMgpbmby8w5umzaI
 xFMAzfSrEf6bdNrBhzW2cTaTy1Tmmy8=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0f0f83 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=6gl_cCoBAAAA:8 a=8wIXE_pR3Rf9qozzn2YA:9
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22 a=Bor9z-CvbNo2M6AZn8_k:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010072
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_101844_893965_07A234B8 
X-CRM114-Status: GOOD (  30.17  )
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
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/28/2026 12:30 PM, Orel Fichman via B4 Relay wrote:
> From: Orel Fichman <orelmz@gmail.com>
> 
> On WCN3990 with firmware WLAN.HL.1.0.1 (SDM630, Nokia 6.1), every
> disconnect crashes the WLAN firmware, which takes the modem down with
> it:
> 
>   qcom-q6v5-mss 4080000.remoteproc: fatal error received: err_qdi.c:459:EX:wlan_process:1:WLAN RT:3082:PC=b00c9af4
> 
> ath10k_bss_disassoc() resets the TXBF vdev param after
> ath10k_wmi_vdev_down(), and this firmware does not cope with TXBF being
> changed on a vdev that is down. Reset it first and only then bring the
> vdev down. A failed reset no longer skips the rest of the teardown.
> 
> The crash was tracked down and the fix written with the help of Claude,
> an AI assistant, in an interactive debugging session on the device.

I've dropped this statement in my 'pending' branch. Current consensus seems to
be that LLM mentions should be confined to cover letters or below the cut.

> 
> Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.1.0.1.c2-00717-QCAHLSWMTPLZ-1
> 
> Co-authored-by: Claude Opus 5.5 <noreply@anthropic.com>

not a linux kernel tag, also dropped

> Signed-off-by: Orel Fichman <orelmz@gmail.com>

I've added
Fixes: 139e170da98a ("ath10k: add TxBF support")

> ---
> Tested by disconnecting/reconnecting and toggling the radio repeatedly:
> the firmware crashed on every disconnect before this change and never
> after it.
> Only tested on WCN3990; on other chips this just moves an existing vdev param update ahead of vdev down.
> ---
>  drivers/net/wireless/ath/ath10k/mac.c | 15 ++++++++-------
>  1 file changed, 8 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
> index 8e604697d..fe9e7c20f 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -3198,6 +3198,14 @@ static void ath10k_bss_disassoc(struct ieee80211_hw *hw,
>  	ath10k_dbg(ar, ATH10K_DBG_MAC, "mac vdev %i disassoc bssid %pM\n",
>  		   arvif->vdev_id, arvif->bssid);
>  
> +	/* Some firmware (e.g. WCN3990 WLAN.HL.1.0.1) crashes if TXBF is
> +	 * changed on a vdev that is down, so reset it first.
> +	 */

I also dropped the comment. If the original code didn't need it, it doesn't
need it now. The entire driver is full of code that must be ordered in a
particular way, and calling this out, especially in this manner, just adds
noise instead of signal.

> +	ret = ath10k_mac_vif_recalc_txbf(ar, vif, vht_cap);
> +	if (ret)
> +		ath10k_warn(ar, "failed to recalc txbf for vdev %i: %d\n",
> +			    arvif->vdev_id, ret);
> +
>  	ret = ath10k_wmi_vdev_down(ar, arvif->vdev_id);
>  	if (ret)
>  		ath10k_warn(ar, "failed to down vdev %i: %d\n",
> @@ -3205,13 +3213,6 @@ static void ath10k_bss_disassoc(struct ieee80211_hw *hw,
>  
>  	arvif->def_wep_key_idx = -1;
>  
> -	ret = ath10k_mac_vif_recalc_txbf(ar, vif, vht_cap);
> -	if (ret) {
> -		ath10k_warn(ar, "failed to recalc txbf for vdev %i: %d\n",
> -			    arvif->vdev_id, ret);
> -		return;
> -	}
> -
>  	arvif->is_up = false;
>  
>  	ath10k_mac_txpower_recalc(ar);
> 
> ---
> base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
> change-id: 20261128-ath10k-txbf-disassoc-e2dd51ea42cd
> 
> Best regards,
> --  
> Orel Fichman <orelmz@gmail.com>

Pending patch can be reviewed here:
https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git/commit/?h=pending&id=86a490d73d8d299be3aece112eeade894d1d7914

Note it has a link to the original patch e-mail thread so all the stuff I cut
can still be referenced via the link.

