Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CC0606A31D
	for <ath10k@archiver.kernel.org>; Tue, 15 Dec 2026 14:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ryu2/1Ui;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iackbfgt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VV5nS/9E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=V3oXptaoQ9MHMDK3uncFHVonyXmJ7U1goPPbxqWp9Vs=; b=Ryu2/1UiC1FdeR
	GqU2D0yYkQhxpBL3/Da2iQH6er3LKFMSDSiGF5oKH67pf6oLn0HIZ33rLTIBq1osfrnlWUrjxBmFS
	FfWtH1mZXwjNUhFAGbUa+yYdsFrjts/Sq9oYXlKHQo3Vnl0z1l297shtp3QZbYXRDG58Tr3NPGKAA
	dVmtw1aOvW8UbotX5G8O4UWNavbGiFZ++TN/uvwxORx1BNqfMG/Y2QDSCWTrOTCoXiSmMbEHaTP2X
	rXVrST9RR5Jdp9rBA+o3pZKVVf0yw1MdXlcSS6qmVDlXSoA0npixBOkFiGjsucS/KL1g3aCagAExl
	vTjROV/S3iT/umk8UfjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTHM-0000000AnnP-2A5T;
	Tue, 15 Dec 2026 14:13:20 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTHB-0000000Anfq-0qRy
	for ath10k@lists.infradead.org;
	Tue, 15 Dec 2026 14:13:19 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1B3N1238364
	for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 14:13:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V3oXptaoQ9MHMDK3uncFHVonyXmJ7U1goPPbxqWp9Vs=; b=iackbfgtjDQNxyOG
	Y/7h2SWX/5zMbtHq/rYReewwTOrP/FG9j+fpbbKdVJOY0Cl5lJq/vW93BE4lEtvO
	RZL+BMw60AFggNewg4DlmI/lrCouxIPpL4ejJ0BczMASEKiue3mrxjPV8qdE6jYo
	c+fdZhSisvd7UoA7WPLjw2q+svpPXycaM7EYQBGSDn4rnICBipENFq8ezZQWjOV+
	wyjAuiSxmDc4bYGCcxAwgxYPpXkilVqgvVR3WTC15iwtCyZIa9xhKMcOMq22657x
	Es/0Yos0/y+FeNooMnT9Fk9+oUYuj36EHzye1GimzUd58c3aMoVbncFn5QovXf8H
	6sahgQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mja1v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 14:13:07 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93cb7f9bb86so179767785a.2
        for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 06:13:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343987; cv=none;
        d=google.com; s=arc-20260327;
        b=s6Wgg9392Ua9Vs+Ug/Z/K6gcW4zV8aIPfVGX+qixGn3/DMNoZy7HIXG+wm13z8tlgM
         aUnSqkuWbUW6PuSGLZ5tBQ43XU1Q4o1f747vNrWU7AsNyYhL0DysuuZlMkUGvwSMmAQw
         jtINh29j/zsUVIEqSp5qQxH0xz1wTyIXvBY/Up/b+7yAN9St/magdbcqal1Fyy3EQavo
         EbwSpnt8Ld0CurVnMQPTFwbYlhxejebmFXF5tKA2NIT3skigJIn2UTAtZiuXqvjeuvJJ
         6IWrg0aNbLN4paT+r/NWpAkzEcoYo/SpBi6bOSo1GSH8dlihn/W4FfMSHVBxE0jb44rT
         a6uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V3oXptaoQ9MHMDK3uncFHVonyXmJ7U1goPPbxqWp9Vs=;
        fh=0S6zOzMQqhWL3k/pwzzyF3LfgyLytEv9qC7A+qeLclo=;
        b=jsq12LeflQ9CxEoUfbB9gNlR4wwl2efCEABKm81w0zWz2nhZbwsOHibDGmItDViqXT
         8k/aobC0Hm3ioZRj0AfiHcFpQvxI2j/XHKwF1VI4xlPR3FY72ZQtapHdx3nSNYMNMx8M
         Fqz4QJT3lN+MzHjjgI45L6mcvM5Ly8vhUGTzkHPsVPMr42NT1GIqL6IZEoGe+Jed4RmB
         55+Qxst76j+jv1tfLkHk1beHEzUFijGvL078ql6yLMJ+k0B3piJLFQ411bLLYjUHZTwR
         z4DrMoep2D6JeP1mHc6g8ZwaVnxCrq4voYl3SN4t0Y/F+SjRGr+CyD5aat5h8t7ZvOVO
         TnhA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343987; x=1797948787; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V3oXptaoQ9MHMDK3uncFHVonyXmJ7U1goPPbxqWp9Vs=;
        b=VV5nS/9EEnHogwNXPP65VBiNvdaVHw0X07D2dj0KhdWG1YyZ1UeE1k1Aw8xx+o/Sia
         rkSiIRQuJlBM4duRDi0nhbQWHspmIvwdq1lDPS1GFokGFsZS2JHPPtlut7gG//kei7uH
         EbQceIlD6vDA6cihJcoFB2+PaETh8OFOgZdFE+qOFVc+jSnAUmb97l138ayDu+s2Uc7H
         BIAXpOwef3bycJKKtUkWNA6uur37+twyw+fEn1b8v47sqBqMbr527ZC0ZeKPpYbBUU5X
         e0IF8gJQyQKqBcEfTjlinsqzj0yzL9BCZ2V8hQZkiOoFIt3RxNn/P2JCeTu8DrKnRct2
         9JqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343987; x=1797948787;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V3oXptaoQ9MHMDK3uncFHVonyXmJ7U1goPPbxqWp9Vs=;
        b=fWC6N5+EVWrCUmYvorU/npYeBcXLaMmdnMlVW2xFN0z47JTa73+0jN/KQdRhPOeFFd
         f+JejKTwc5b2cmWdkGR1kqd0+zwnOKwy0t4vcPYtQIcg2isMtAKWZeNq/JOYlUroOHqp
         qp5WCDWxwou0c9t+IcqVlBGSAs6E3T0ZWskJ+FaM4zhjDDW0qa58xW/VSKgi3hYcSjqX
         Acxx06bsToNNWfeFuRYNIIf1v/XHw97g7LgPAnYiBzbxPGNW9hKskxvulA88mSLhkud0
         uZafXLiOCY9+O1yJUZKGWfbRG/E1kycA7XQGRFLwe5UIUR0sWIj/oIWUWLxKZ0h/Qmq7
         zzfQ==
X-Forwarded-Encrypted: i=1; AL+hErHQ1CzPS5/B9ecTBwBtwGDQUHyPvsBsZ+9kH+3YdSF+SCTf0ebMRZ/vhhV+5GZhGb3drKVdStg=@lists.infradead.org
X-Gm-Message-State: AB4q+uGLVzA/BeH20IHOvv8kNSpfZ+zp2u+djitdz9vr+aoYom1eo9ko
	Av0GWg/b3iRWUe1PGYW2zQILgvR+t51ZfpzfNHPlQLbpJI1EVb6JqS7yLIkTxkqFkF3dckN/0mq
	pbWPOQknlw1grT71KXO+R1BCfSQrpwRvXEB4XZKIb/cdJ04LFJ65YhUEZsDEujDcBofd7j3Gojp
	uE6gq1a2FvseCuVao2MsEm48bPCq5h7KO8c3OCWKY=
X-Gm-Gg: AZFdTZegSFw5dkLxOSQJvaZL/9mAnCxPMgvb2KvzSpOjP2VrZN3cR/WB0QXzIhkliuu
	ijRQPDH6pB8x/s7DQzwOnXmEMVhRqtsjcMCd9LdD8bgamUfEvW/2AZ21R5Pcbbsy4yzcC6HK1NI
	Ttc++oqlHVyvYM7McEStAmzjY5ItucLHIVJb4BCY4P/LQn4OX3EPAazUnQbuCyLIkAvqSkTO2yu
	yOolTJoU9DP2/P+czZ3aPwbM785l0L/bxyYB1nWbozML5PcZOPCaobQyNwMIZoyh4ZI+rfG2MfY
	xuX0tvWP8t+ZzgSNbSGFb2mL1r/XckQClC483Zo=
X-Received: by 2002:a05:620a:1990:b0:94c:a194:bf1 with SMTP id af79cd13be357-94ca1941069mr869410885a.23.1797343987257;
        Tue, 15 Dec 2026 06:13:07 -0800 (PST)
X-Received: by 2002:a05:620a:1990:b0:94c:a194:bf1 with SMTP id
 af79cd13be357-94ca1941069mr869403185a.23.1797343986640; Tue, 15 Dec 2026
 06:13:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209133448.1144601-1-mick@yoxcu.de> <20261209133448.1144601-2-mick@yoxcu.de>
In-Reply-To: <20261209133448.1144601-2-mick@yoxcu.de>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:12:55 +0100
X-Gm-Features: Aa3M54pCBZYe9lOuJcE-eKWUZseOKOvq2soXw1v7RKz8KG5PbopuQ_8r3VolOdA
Message-ID: <CAFEp6-24gwDEDZCNvkyZ62d7L1i96Va8hcTQjREby7wGkVEbmw@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] wifi: ath10k: add WoW wake reasons 28 to 38
To: Michael Auer <mick@yoxcu.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 77MLgzVTAeCMEskIQ7ivuH_i2Fmpx_bX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfX+qopeI0vLG+e
 QsHn4C8gO4kgtKwUoRmG0ak0oURJhyCcZD+Y7jTVNYaapvkW10xWS2GLA3InqUNhcemWRWgaxyx
 TGTvnwM3xUstp+cMbMxMdCKzlaGCQWyxYgomex1tM+n9G9IQnbK+wrj7XwCKKhCWiitlRl1TmCk
 VKPlsuPvYiKF5DvX8ZD06NYgfDJ8qG/QoCyaaDG2FyxWGta/4jApY3HVI4X8vwBRcoH3YL124RA
 ZqzPl0DasRxGuhZqf7wlrYZk9jrrpM7KGtPK/PsFaZrVape2ooI1aC3fOlS2bHNAkNy7QE8Dy1D
 dFYtYuypp2rehy7qLdUE/3B1xg6nQb25nphzVblPZHAbDxjXPvAEJZ6buzYev+gsx3ty1Cs5W+h
 5eLj3kAY4aFM9gw9c3JX5oR3Dx//HiKTGngahbzVGDdxe4hRI142ccHwcVhYqz5btsTeBSdhD+d
 27/6M9igXZXedUMjOuA==
X-Proofpoint-ORIG-GUID: 77MLgzVTAeCMEskIQ7ivuH_i2Fmpx_bX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfX/qpGW+0I1OzR
 SnXRmR8K5453Thmx5igdd4O8LXfeSuiBJD+POPjBRDTFH7ibOzsMx1SUUl+sd4mUXH3++ImtWff
 vwz8svPAg/wUKAQ4pS+hYyqCev8PNbk=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b214af4 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=ICYLl7Pk4l7hwN0V23EA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150056
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061310_437281_851F9AB7 
X-CRM114-Status: GOOD (  15.88  )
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

On Wed, Dec 9, 2026 at 2:35=E2=80=AFPM Michael Auer <mick@yoxcu.de> wrote:
>
> ath10k's WoW wake reason enum stops at 27,
> WOW_REASON_CLIENT_KICKOUT_EVENT. WCN3990 firmware also reports higher
> reasons, for example 38 (WOW_REASON_ACTION_FRAME_RECV in Qualcomm's
> fw-api), and the debug log then shows "wow wakeup host reason (null)".
>
> Add reasons 28 to 38 with their fw-api names, and also print the
> reason number, so a reason without a name is still visible.
>
> Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1
>
> Signed-off-by: Michael Auer <mick@yoxcu.de>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/wmi.c |  4 ++--
>  drivers/net/wireless/ath/ath10k/wmi.h | 22 ++++++++++++++++++++++
>  2 files changed, 24 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless=
/ath/ath10k/wmi.c
> index e57588c19c80..eca6bb189577 100644
> --- a/drivers/net/wireless/ath/ath10k/wmi.c
> +++ b/drivers/net/wireless/ath/ath10k/wmi.c
> @@ -4673,8 +4673,8 @@ void ath10k_wmi_event_wow_wakeup_host(struct ath10k=
 *ar, struct sk_buff *skb)
>                 return;
>         }
>
> -       ath10k_dbg(ar, ATH10K_DBG_WMI, "wow wakeup host reason %s\n",
> -                  wow_reason(ev.wake_reason));
> +       ath10k_dbg(ar, ATH10K_DBG_WMI, "wow wakeup host reason %d %s\n",
> +                  ev.wake_reason, wow_reason(ev.wake_reason));
>  }
>
>  void ath10k_wmi_event_dcs_interference(struct ath10k *ar, struct sk_buff=
 *skb)
> diff --git a/drivers/net/wireless/ath/ath10k/wmi.h b/drivers/net/wireless=
/ath/ath10k/wmi.h
> index 7f50a1de6b97..b59ec3728f13 100644
> --- a/drivers/net/wireless/ath/ath10k/wmi.h
> +++ b/drivers/net/wireless/ath/ath10k/wmi.h
> @@ -7060,6 +7060,17 @@ enum wmi_wow_wake_reason {
>         WOW_REASON_DFS_PHYERR_RADADR_EVENT,
>         WOW_REASON_BEACON_RECV,
>         WOW_REASON_CLIENT_KICKOUT_EVENT,
> +       WOW_REASON_NAN_EVENT,
> +       WOW_REASON_EXTSCAN,
> +       WOW_REASON_RSSI_BREACH_EVENT,
> +       WOW_REASON_IOAC_REV_KA_FAIL_EVENT,
> +       WOW_REASON_IOAC_SOCK_EVENT,
> +       WOW_REASON_NLO_SCAN_COMPLETE,
> +       WOW_REASON_PACKET_FILTER_MATCH,
> +       WOW_REASON_ASSOC_RES_RECV,
> +       WOW_REASON_REASSOC_REQ_RECV,
> +       WOW_REASON_REASSOC_RES_RECV,
> +       WOW_REASON_ACTION_FRAME_RECV,
>         WOW_REASON_DEBUG_TEST =3D 0xFF,
>  };
>
> @@ -7095,6 +7106,17 @@ static inline const char *wow_reason(enum wmi_wow_=
wake_reason reason)
>         C2S(WOW_REASON_DFS_PHYERR_RADADR_EVENT);
>         C2S(WOW_REASON_BEACON_RECV);
>         C2S(WOW_REASON_CLIENT_KICKOUT_EVENT);
> +       C2S(WOW_REASON_NAN_EVENT);
> +       C2S(WOW_REASON_EXTSCAN);
> +       C2S(WOW_REASON_RSSI_BREACH_EVENT);
> +       C2S(WOW_REASON_IOAC_REV_KA_FAIL_EVENT);
> +       C2S(WOW_REASON_IOAC_SOCK_EVENT);
> +       C2S(WOW_REASON_NLO_SCAN_COMPLETE);
> +       C2S(WOW_REASON_PACKET_FILTER_MATCH);
> +       C2S(WOW_REASON_ASSOC_RES_RECV);
> +       C2S(WOW_REASON_REASSOC_REQ_RECV);
> +       C2S(WOW_REASON_REASSOC_RES_RECV);
> +       C2S(WOW_REASON_ACTION_FRAME_RECV);
>         C2S(WOW_REASON_DEBUG_TEST);
>         default:
>                 return NULL;
> --
> 2.43.0
>

