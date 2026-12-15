Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAF8606A33D
	for <ath10k@archiver.kernel.org>; Tue, 15 Dec 2026 10:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nvb59pQT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bww7yD9D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EAEdZUCD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C5hidsitudwcwdITSUzP89tpNWMxX3PXkNm0ttLNNiM=; b=Nvb59pQTRmpGOn
	CTRgbI/YXPCNiWg1lioylKVQ+L5l+w7UJuWduJVW7IBkWEZTF+GOKMdW4WLsO0FhlyFoCJ9wa2ZFQ
	UTNsvAt/VevHTa98fQR8AVX7eSM+rRaDBQJ6ExMipPsOUyNReS808w5N0o8A/DLuGahRbivBZw5an
	f1WeVicKpN3neMaEffEZAPUaQpOjlVW59R2ciqID48vXoqoxp5SSU3KgaY6dtiPJkOcdBtcLHa+Rp
	+OiTf3nmpGAWKgCxXY44UmN9vw3d9ZWkX/n7Uq0y7xer7wTvPCqD1FzNTUzwVBExZD4hkB/C009jk
	1lqj+aaeqZktgYlTVZ+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPyr-0000000AC7Z-0YGT;
	Tue, 15 Dec 2026 10:42:01 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPyo-0000000AC71-17HL
	for ath10k@lists.infradead.org;
	Tue, 15 Dec 2026 10:41:59 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA3uIY1465427
	for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 10:41:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C5hidsitudwcwdITSUzP89tpNWMxX3PXkNm0ttLNNiM=; b=Bww7yD9DvRZJLIsP
	nus8nYaBh2in0LA3FxDQJiBnSvOUVdDcBB6FVzX+7HMfNxFDprP/blGHopnU96lF
	8tP2mbUAnvn0QyfB94xEpagjvpy+/nG7xtuBbCDLbpQIwh5P9GsOjMyTz2ztGape
	Ez5wGLs9Ljg3bmI78C2ixP7Nxfxz0EM6Qk6KHOUZrCf/5dEYz0PObjtBen38vLt6
	bEL97s6lqM4myvCDdnCDdx4dqtows1dK/HKPtYKWCO1UQt/9kZ0mMWGOsrZOMWBR
	cH8RXpskXyhHuOnJ3sapMZpY5YqohxYSa5JtGQfOoKOpWwqvpHgBHdLheMKK8qci
	lNfQ5g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41eky-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 10:41:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2c0e6653so123007385a.1
        for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 02:41:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797331316; cv=none;
        d=google.com; s=arc-20260327;
        b=NGvQ0gYi+LsFQX6Zh6woqHodYbSfsuhX2ppCTbbiPhxdSv/ZYQ4vTxpyqUshZG4Xrm
         oJ/PwazNvYBPuxT9JxJ15JtHkRYpMzUBjbjwzmR4iDhejbfqMgBr7t3Q3db5JwPngker
         F5ywLuGv/HDJZ9afGj3gCbrTTatypdnR1p3Z5rH3epkqgtR1NiwXYYmcFFkm7PGaQX3E
         ZSoBOEuJAZQtSI2q0zWeYeaz90qStYE3TxnEKhSI8ls6G/csyYZnVSx6MBMVaO+voZMm
         uhOQlDhRJS+dPiF7vJ3CrIG4G8ITw1xAbGGZ1l6vBZIT+b+CmH/0XP0diKWjAkr8l/EU
         ypPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C5hidsitudwcwdITSUzP89tpNWMxX3PXkNm0ttLNNiM=;
        fh=9bk0dZFRks6kg+kwdKwfiqBEA1SCP/VkBQa8LfjtrJM=;
        b=S5UAJaF4Kuw3YbYiuLhhgBAOe5AKGA2OjaD4Hdz9DRrxSpAJncJghIYKT1xT2YLh1G
         r9/TnGwCDc3WxV0W2jHM2URE2JfyEMSO4vlFRWJ7ORvJPL/0J3cGNRZ51mLXdi7lLMFt
         DcHWL3GHc5RWL7Y/RjLNr4gnbnQv7TmSuYFJbLthQ9HqlP51Zv6DqKgW5ZpQcIEzu5JU
         Vss0tfS5pnOdniWTACCvrpZYk41OvFLoJGe7XHDbPInyKlY+6+C5sha+t75Yxyf0ZhE7
         WZlFjkv127e93XVRX8yztN4+fbYloXyOWXBNKXfnVmEC1P2SrUzjXAQrQ6R1CwOAI/29
         +FXg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331316; x=1797936116; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C5hidsitudwcwdITSUzP89tpNWMxX3PXkNm0ttLNNiM=;
        b=EAEdZUCDtGEx7jGJrBkLS/m2qJvoZNxd672OZmQQ3Ld8uONbWXVXssbBtKdLI9vlv6
         vw4fXj35CzWfjVK+eldDFe8ZXtuYSHQZJVRX2Gnh7a58tSzREzOu/nwHGXcX8wxkiRTa
         xtcRQ5DJHr1eP2yDq4T0hXJiWnSJYALeSz17FQjA6n0ueDmKcQqmcLeABMP7UH8IawjI
         yE2TwJh1BLZNrCOEdeu8tt2Vdv65or/gTEI2+sv8il9CYt7G3gHmS34ghYAOUJz6C9hh
         xreZr5J31RH4p2/2QaAluz+kldcAc+LLv6FKlFMz3Poinm3ooOkvPSIvYHOejJNWl4On
         Tlrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331316; x=1797936116;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C5hidsitudwcwdITSUzP89tpNWMxX3PXkNm0ttLNNiM=;
        b=csedpk19jaad0dcuE1OTVIBCAyorimFgqLIkr7Y8QuJhGlPGTayM1sLoWQkTsswjk6
         O+OYsssqCNQ78y1mTe+Kl7D6brtKRvOBEFUZy7P1cV7FYwAFTV4WZWg5MootwY3oUs00
         vEDO2sHzGwi5ddcLcno99wnkjTfWoDFuOPRR2VShR7oqUuhRQrhdEV2N8VnCjdiaAJGN
         Ux+BlRfTvTDe91u+2ndmXHUcqRced6RIP5OYKiG3YPI2rCvCgrStsxfGsUEHsolfz8fD
         Zwt8gbb3tgMniv6QvG6e4PJ1dJ0kfoKGQl2fVpsQRyV4o4G7d+J/1/SPxoR5ACPNxXWW
         BYvA==
X-Forwarded-Encrypted: i=1; AL+hErH+EaIde5ftGRNkW7dGeiXkIAM1w/hlDb//wKVvllmLkY0sxNSleFdN8f6AkoNkyaL+0KeMucY=@lists.infradead.org
X-Gm-Message-State: APuU4Z91p7WIUUPLjWBNYslDMo+D8h4zkzDWcMgYatK2eORKKImI/YFL
	ACJfXrLCrLlY6f7bF/zSXqaTvHgJnJevYGtONYE4lWoFKnm2iRmpR27re2hkaKe854N42qBUXet
	qktXst+mxRTYJNdkH7EdaQLOyXrfEfn5ZZxPAAFNsFkPPl54S+VSFjDTaE5fj10VH/10P97ME8q
	KeIq/DoxJKA/YLCVWR+ICd6Ls9+CiePo/pc9dkz8GI/RVKKcq9fA==
X-Gm-Gg: AZFdTZeT4A/mJEZL0aPCVuPsYYedirjJYIaSvxoJdvPNsBYFqkh+ITU9KE4akm2J0Ss
	0RFB1QDbkIv05VwrieGi9OzOWtekkHDX73m1L8UHuKmJb5mzVBbcvs5Sj8T2WBVPV8o+m1wAnZJ
	1QnGzF/hGrXOnHydMMkH8pAxoXFNOAYx3oSlE9bVfMJ3QvW9QmAhqFNYtMmOFuGoXnR1irXVqvd
	+kk8Y57gv+eq6m6uKivtov5hXtIZAMb9HPtT+RYRfVPcQ5SB2OV3RdQnmygOviyB1IgcjsjMZ/k
	BMlaYOl58Qva+JPR8eEaZycv2zHGymU5BGrlZek=
X-Received: by 2002:a05:620a:4713:b0:949:6d95:f63a with SMTP id af79cd13be357-94caea83e8emr317021285a.78.1797331316499;
        Tue, 15 Dec 2026 02:41:56 -0800 (PST)
X-Received: by 2002:a05:620a:4713:b0:949:6d95:f63a with SMTP id
 af79cd13be357-94caea83e8emr317017685a.78.1797331315883; Tue, 15 Dec 2026
 02:41:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261114090737.64348-1-tomaspaukrt@email.cz> <20261114090737.64348-5-tomaspaukrt@email.cz>
In-Reply-To: <20261114090737.64348-5-tomaspaukrt@email.cz>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:41:44 +0100
X-Gm-Features: Aa3M54raLcYS7Gp2hQHSIQhaXCDE-B-JuWwokEp_nVa1IRYFP_R3je8Mkw12ujI
Message-ID: <CAFEp6-1fhPwPLrBZ4ELSrLf07Qcf4by_sbOaQttdt5Hc5rL6jA@mail.gmail.com>
Subject: Re: [PATCH ath-next 4/6] wifi: ath10k: usb: add hw_params for Atheros QCA9377-7
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b211975 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8 a=vekOJo3bbQT-II49QkQA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: iQvKOUVU4GA04MmJIy_GyJ_--ZIKpWzC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXwkFXErxg4TPT
 s4X8ebo2LRULzppiJu5L5YQKFM7LzaPZPeN2nN3TNElHxucu84KzOJn2HTxaIWfi5q8Cvst8wjt
 yioKwfSEiQY/igrhPd+KDbhPGFimsdbYmPL2oQ5p5Dzo9W2GLWcx+5trX91wkTFlY7EiYQjirgS
 qRo8xLR5C/grtVcg6Hg4+OXUVOoO5tz/KoANymkkr1FCoPqbh52jzlH6p6E5ZMf7IVWRKKewsz8
 yZ75kPR32FWqkIhIpqbF686VDIyFvjCJxzt15vTMhTwJxZrUgHL09NMpeAuzwb/HAyk4Ty4Cxox
 SOtUH3ZuGeoWdrDr+uZJTQDadamMlZAoiYksbrr0/iRNNqCsuGiaiDAlYGLquL1kVK8oZr+6/xH
 wt/DxBD6zJXU3NH8Y7IWHsMEtXckt4jEewE4BfviOY5lczIWC+oXjbi21vG7e6ZojWlWcYvT+Of
 DfYKGOVND+dMraW+PpQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX5YKum20/FtAS
 A/JUwTq+j2QfVfkr49OHxaxew84ErUORQi/HKv5ClJKMxryc+qc/ioJgr2K810pRv8MESF0MmFx
 MCMuKpx3zcHV4NRhnr6E5quFPTlTXzk=
X-Proofpoint-GUID: iQvKOUVU4GA04MmJIy_GyJ_--ZIKpWzC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024158_311074_B84CBCFE 
X-CRM114-Status: GOOD (  14.82  )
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
> Add hw_params for modules based on Atheros QCA9377-7 chipset like
> 8devices BLUE bean or SparkLAN WUBQ-159ACN.
>
> Tested-on: QCA9377 hw1.1 USB 0.0.0.111
> Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/core.c | 42 ++++++++++++++++++++++++++
>  1 file changed, 42 insertions(+)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index 0741b7ee073c..b7a84980a088 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -628,6 +628,48 @@ static const struct ath10k_hw_params ath10k_hw_param=
s_list[] =3D {
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
>         },
> +       {
> +               .id =3D QCA9377_HW_1_1_DEV_VERSION,
> +               .dev_id =3D 0x9378,
> +               .bus =3D ATH10K_BUS_USB,
> +               .name =3D "qca9377 hw1.1 usb",
> +               .patch_load_addr =3D QCA9377_HW_1_0_PATCH_LOAD_ADDR,
> +               .uart_pin =3D 6,
> +               .otp_exe_param =3D 0,
> +               .channel_counters_freq_hz =3D 88000,
> +               .max_probe_resp_desc_thres =3D 0,
> +               .cal_data_len =3D 8124,
> +               .fw =3D {
> +                       .dir =3D QCA9377_HW_1_0_FW_DIR,
> +                       .board_size =3D QCA9377_BOARD_DATA_SZ,
> +                       .board_ext_size =3D QCA9377_BOARD_EXT_DATA_SZ,
> +               },
> +               .rx_desc_ops =3D &qca988x_rx_desc_ops,
> +               .hw_ops =3D &qca6174_ops,
> +               .hw_clk =3D qca6174_clk,
> +               .target_cpu_freq =3D 176000000,
> +               .decap_align_bytes =3D 4,
> +               .spectral_bin_discard =3D 0,
> +               .spectral_bin_offset =3D 0,
> +               .vht160_mcs_rx_highest =3D 0,
> +               .vht160_mcs_tx_highest =3D 0,
> +               .n_cipher_suites =3D 8,
> +               .ast_skid_limit =3D 0x10,
> +               .num_wds_entries =3D 0x20,
> +               .target_64bit =3D false,
> +               .rx_ring_fill_level =3D HTT_RX_RING_FILL_LEVEL,
> +               .shadow_reg_support =3D false,
> +               .rri_on_ddr =3D false,
> +               .hw_filter_reset_required =3D true,
> +               .fw_diag_ce_download =3D false,
> +               .credit_size_workaround =3D false,
> +               .tx_stats_over_pktlog =3D false,
> +               .dynamic_sar_support =3D false,
> +               .hw_restart_disconnect =3D false,
> +               .use_fw_tx_credits =3D true,
> +               .delay_unmap_buffer =3D false,
> +               .mcast_frame_registration =3D false,
> +       },
>         {
>                 .id =3D QCA9377_HW_1_1_DEV_VERSION,
>                 .dev_id =3D QCA9377_1_0_DEVICE_ID,
> --
> 2.43.0
>
>

