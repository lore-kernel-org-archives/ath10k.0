Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F07606A325
	for <ath10k@archiver.kernel.org>; Wed,  2 Dec 2026 17:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cnTjrF/E;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pMzTo8eQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RIISKGVG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6SHExthSGA3HacWSLKw4NIy27bzW5FgOF+lk8rIUuxE=; b=cnTjrF/EkpmtFZ
	ti3neXejq8dje2XyXKPb/Y5/vJK/AD7UzqilX/1Y8e3zxj5BNFEtZFXyZ1bRSeUIdNn0y2uNoM01f
	XC/P/AiwLVJvZ0LcePBEyJFyN+XWw3/fkrbzdIKR9GTMK4RaaLH1zHH5dq3oB5EHR+tPakZywPUKx
	JTT3yNY8KGjIwolat+lvTJ8RTDW5kylZGUcWKHHEsx/aKzt1dvBnnT8NZqIFikuz1FFpxL3rzfTek
	14I5GdyuxVRSiYyD89yTO7bhGx+oMjWxPZhUrAwMWZxwlTqNOm3apF9961mnuhQ43wexE0+e8gp1D
	Sua3M4/YVvSSJbpkxneQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoFy-0000000COjo-0udl;
	Wed, 02 Dec 2026 17:36:38 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoFq-0000000COhh-3yFs
	for ath10k@lists.infradead.org;
	Wed, 02 Dec 2026 17:36:34 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Ha6PA3657910
	for <ath10k@lists.infradead.org>; Wed, 2 Dec 2026 17:36:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6SHExthSGA3HacWSLKw4NIy27bzW5FgOF+lk8rIUuxE=; b=pMzTo8eQFJJEHCFf
	qfX+zelSIm9hVJpVxaovmct8ZQvk1qe5vHlt7VuHkZeUb8TYfWT6jZdEW4yz4V4/
	caqx2Kxk9H+laEAs+Xja9yDhiaBqzlM7WreWzf9ek/twT74evmTt3IRgSODLZXW7
	eb2snDQxXEqL3G5RGJUhIA2jTPr/M3G4SzQmdBQPKQJbX5O8tNDLim/gssUChSV1
	BKFqAzLRFZVLjV4yr13OIb6CGgZLSxYLwBsN7rr/wGjXdz7xsBJO+0oRpA7Dhm2u
	vng5Ie4zV8zw9eOxQ4uD1GeYom+E1dyxS12YA9Al8ionPzDQzYHfK6/RT3alc8bt
	HUFszg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaqrt818b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 17:36:27 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b56c696405so7970515c88.1
        for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 09:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796232986; x=1796837786; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6SHExthSGA3HacWSLKw4NIy27bzW5FgOF+lk8rIUuxE=;
        b=RIISKGVGuMeM1arkcboJZ0sn8Xw8pJ1iVzPi3XjaKC526KEYFZCEZXevXJN9VSk0RP
         PguQp3NXyqoC0szFNunZjLRee+JVXyQnUcKd6GLB+NRcX2SMDXc0bShemBhcS6yOD9KE
         GIw/8FVzM2sf13dr87Y9U9sKdKJpOzw8UjP+MwkUMT+qWN+/kajDcJ3VlrQ7kRRK9IGL
         PRNuYWtIDTXPZ1Xl1wQuEH0K5/Hodb310OWtvpgXpgeTvLNDqcgyxntzN+DIEvrHbQz8
         /I17dwaZHux7GRVCee/NVnHTQkeOJnQvAvSKmDHezXx///mpUf37IbE4Kclwj8MleDUz
         WOLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232986; x=1796837786;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6SHExthSGA3HacWSLKw4NIy27bzW5FgOF+lk8rIUuxE=;
        b=l0xyyaQlY6hn0aqQoCbhhD2hnOTut3GfIDdEQAc03KgWQzepXvwyDSt83DFSfvJ2vu
         nKqpiXzy62NJ+Nw4jyo3qaRSmJVmAIsWdwoVJAdLnwGLqlsvIgng03mAhxG59J6WEVVT
         6OkBarDMfD2lBGKHZd+BSMiHMcSEr0vEl66d5zyKLYCX7sTgOra61QGSWadVNMQQmQ8r
         5Msrq0HP/JwV7Cb12zjg2mX3O4yZt6MBtI/5YaRXlAlFCvD16ojwHgxKHaCiwl2utlBk
         Okek0IUvqkkfagfgxlVd2yWTgh9Igdx7Fbk4MOSIMEkepEhWTSKy5w8zIQyJli6GMBDg
         eWqg==
X-Forwarded-Encrypted: i=1; AL+hErGb7Iscy00wHgqbXXlKFlmErjP8FlJ2Q2DgR6QXldrKiEe2GeQitSuB+aOyibMEDC3sYGRVF5w=@lists.infradead.org
X-Gm-Message-State: APuU4Z/NLii9saGMJHtnfZPbWoVEBsILnNm4UVqNbcqwnJVHch13Ciu2
	kruTgRAelJ3MW6aqj8jcoJ1oFOHQC5ngYbDoUhrinRORURMiTCkfNPndQ4gWrpGW8Ys9FRgzL9q
	896Mw5Fp6akn5vXwM1wVqmnZ/qj2HhjzeQyELTYo1/f7zd3jh8e2ezH38ymk4Rmso8B1WVwF0
X-Gm-Gg: AZFdTZcB4H5TkyoMXxJYnMXfQj5FI7LTKX8tlFP1tE9qpSHwiHPlVebKGrTZ2IcaEQ8
	PU/FBIIcyf07Hy/gHI7V8L+Y78YhU96SUrB0sFDTb0tZuHSM0MCxCbnQ/NWqHZOa8bMcmy+Du8X
	hbSJlSsI7OVHYN0W+wpE+4JPJXo9O+3w1s39qPnDQ+Txt+g2Qoti/w2u6D7QmNJ/dgBKzlv5Y+F
	CCJho0sjdYT1KYeEcAC3Av8WtTD9BxDbJU8mH8dzXhBt5yJg1H8tv1LB0DixT/GSNmuhon2rlqm
	iqwht8td50/3Z/2Qy2lH2Vz5wfV+n4LW2tZtY6Js+RdaXxDC5BoP2KZ73OHFjD5wItpLJRBTDc0
	Ruhlq401KJyGFhWSNUBnCLfprM/bmJtOid31hc/piEj1k1ldjm0Jsq/lIlvXgB5KQN933uu9ekd
	+PncPGYIcleGyvRthTrVNw8W5nDpUn
X-Received: by 2002:a05:701a:844d:10b0:1b5:888a:a1ab with SMTP id a92af1059eb24-1b5888aa35bmr26658982c88.15.1796232986359;
        Wed, 02 Dec 2026 09:36:26 -0800 (PST)
X-Received: by 2002:a05:701a:844d:10b0:1b5:888a:a1ab with SMTP id a92af1059eb24-1b5888aa35bmr26658944c88.15.1796232985652;
        Wed, 02 Dec 2026 09:36:25 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm94714471c88.8.2026.12.02.09.36.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:36:25 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Orel Fichman <orelmz@gmail.com>
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        "Claude Opus 5.5" <noreply@anthropic.com>
In-Reply-To: <20261128-ath10k-txbf-disassoc-v1-1-c714edd639a3@gmail.com>
References: <20261128-ath10k-txbf-disassoc-v1-1-c714edd639a3@gmail.com>
Subject: Re: [PATCH] wifi: ath10k: reset TXBF before taking the vdev down
 on disassoc
Message-Id: <179623298491.1950269.3945819933686078961.b4-ty@b4>
Date: Wed, 02 Dec 2026 09:36:24 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: eqm8m2CcbKvkmOZ6N7aL_vpfHon5I4w9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MCBTYWx0ZWRfXyCdK4m4rw6MO
 KvlQekmtgVbNQCuQ7Vw0yAiT91ynGPUyCxFCNTkCtdy0w8Vxm6KhbXaIR7NIpbSjz4rGdm7Nyf6
 xpmCnVwnKG9fYJLbw3b3Xd0+fj6Qn+k=
X-Proofpoint-ORIG-GUID: eqm8m2CcbKvkmOZ6N7aL_vpfHon5I4w9
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b10571b cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=3F7I4GfNYABlCc5iZtsA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MCBTYWx0ZWRfX2GqOi0Uh0oVG
 ghFe5LjG2qoa+b87cqncQmQAP0n6XRKajRX31oeSFcJhnIGf9ZgFIH+Ha+L0LHbs1AF24pSzcDn
 eOvbfFBKO6guVOoz5KX0nkdR7cn4cheikBpF/w/KR4O12U5N0gC9IkVzfFAF8JhBRDxTH2tmijK
 BVqsD91F7PINx+jdl7RI5EuXmyDLR3zpOQwYMurxPEp53Wmu+ZB5zyPBPqIcnJ2ELh0dXF9506w
 S0mjflwluxKaIy6hfrLMvaf9EI5MkNfIxzNuRcp6DkOFjHGAqQCx0WY1JdG7LVc94yAGht0rbTM
 os5kBkRcG0GVfj5itl9AMucij+wfQfXFdeF4X4GQA8fNydltryDP9StfFisv6j4w61yDBqA2IY2
 MruHI5eglo3rKsByCdALVtNzAbotNe/xi1k5kZOdRfWc32nJj/AFHz+WL+kTD5W81b5heXOyplj
 JcqbIm7X9RkLjbf7ORg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_05,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020070
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_093631_156263_AC70139A 
X-CRM114-Status: GOOD (  10.34  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 28 Nov 2026 22:30:35 +0200, Orel Fichman wrote:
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
> [...]

Applied, thanks!

[1/1] wifi: ath10k: reset TXBF before taking the vdev down on disassoc
      commit: 0517d60096eef290c65fa60a71bbdabd0fdc4e1c

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>


