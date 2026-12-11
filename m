Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9810F606A325
	for <ath10k@archiver.kernel.org>; Fri, 11 Dec 2026 00:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=irpN5wbG;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hbEVUJQl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NAM9R1eh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0SPtyjDRWDimYrlCjTEnFH3hph1GyhURIC4yI7t6b6M=; b=irpN5wbGnndsfZ
	tz0JiKuFAWWsZVGFuI82YbyijNh8jZh/BtbaF1p5JB6rG03QOei/Qx+Mc24NS60GLsrWSm2D9e+UH
	DjOT5ezkQc1j8+yoD6OPNJJMlHUn5BULBZ7sK3ALGpWYQlqEsXgQ9dm9U3TdbGAFVTpjsvvxDOECd
	RD8ChNrSJsgW+cYAQ8jKuoVLVcDEIIVYArRlGvQUrEJ7whLXl2dxXlW0Z5YBtiArGkdmJ9oJ+IzrN
	Dy9R7ggTuBChCH1byHW0hmH0jsbgi+i/CqqGC5CxruXqp38DSFLgI93C5m0la6YF1owOkA9Yn+wOv
	C6M45CNhQn3+Xcv2/CKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xboAa-0000000GuDE-46Zg;
	Fri, 11 Dec 2026 00:07:28 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xboAY-0000000GuCg-3VH7
	for ath10k@lists.infradead.org;
	Fri, 11 Dec 2026 00:07:28 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAKt9ZZ1528346
	for <ath10k@lists.infradead.org>; Fri, 11 Dec 2026 00:07:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0SPtyjDRWDimYrlCjTEnFH3hph1GyhURIC4yI7t6b6M=; b=hbEVUJQlUPwX7RwI
	GB5fZX8R8YhQw1+4QsPoIMEGSOCXHk8OC1Ho0ceCpvVsHZ+v0DxR5tvrUpRCdTN8
	E5YqZ4MGChDNqR5ZoXQonapzWGA4HQ23f2w66q/bB2QAXF5LmkACD7FNiZeZswB4
	gMQp/rpa99/H5PtqFhbsMVqPRrGjavwhvurFgD2QBjf9nacGzJUeqEHup0CuYJOK
	EUXRCuViYtECn5Rp6SR+gjFfzhrPV+fGkDhIdTvt1ZbKMA/WTJ9nFephdVNTx1/J
	X0RA3fKAxnqx8iNbs+d9fNI3WmChH+JOCFshx0+TMsX4DQ3VbtjtbmuT2qyQ8wnc
	3cY+Cg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htgjb4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Fri, 11 Dec 2026 00:07:25 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso224437a12.0
        for <ath10k@lists.infradead.org>; Thu, 10 Dec 2026 16:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796947645; x=1797552445; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0SPtyjDRWDimYrlCjTEnFH3hph1GyhURIC4yI7t6b6M=;
        b=NAM9R1eh3Ye7BkXQ3iAlYz/04M2Vs4rXXwMkWzv+wC9xHf3FX4YE0Kwem894VeTRmh
         IQYW+1z/fhoe0mylC6qyFYwxlM/HPdwtpXnjNG7Zu0+TRsd3JR53jLwO5t7j2O+6+TWz
         UmRIEpgPm77+jLrTqkNHrl5xGEvv54x7sX00jPUvyZzNBxCgPzxqLsyOSpJFAkHiAHhb
         Qrt6gmFhvGC6zOLtEbH8lqCeAJP3NrObuZz2liGUstuqrIoYSLAIbZQPXpuEwg0tKd52
         EFr+sQpxHhWoCwkSHxMBuKdXUw8XEK4YUBWdDzrR8C2PtLxylRe/HgDKFvXmnEW1rLsm
         ei5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947645; x=1797552445;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0SPtyjDRWDimYrlCjTEnFH3hph1GyhURIC4yI7t6b6M=;
        b=taAnyhlRTpPsxUgyOUPwMyC+5+Vo/HqChEGRGFz3r92jnLnYlTmw9AkYWxRlEvrgKT
         tkzrgKiBm3m33HkehZSx9lZ6Vixc0VRZawAhgnHqdkEee7K2dtg0K9UTFaQDqAE9uHRM
         1/YGYLQAivE31NjJn6g6TbhH3zzsXyvLhbiXMjKM1E6PJ7Z8suzIW7BwBpBqz2/bL2J4
         bZcGsnhagjuy6jt4Dw8PEATzytS9KthPV2RYY6bbDmk/97qFrHqV5kJMtTV3guhC9Bii
         NeRtKzXclqYQMrf5wRRUxRPMRYXVS0MckvN2GHfpt32DP/a5+Tzv+KnH+JZs0Ve+fW7P
         R9ng==
X-Forwarded-Encrypted: i=1; AL+hErFQTieMWvX/IcXu+COJkaV07Mtp0jdwVweUeaOG79lKsBKOpel0TjsOls1qKagWR9VSr1yV5Pw=@lists.infradead.org
X-Gm-Message-State: AB4q+uG0/9K3YO+cFtC8c3WwOWA/gZkqwhawb0vo61Hgs9YO0A5mOyRA
	8yD3rOAYl++9E1IOBTluLUc/Rtr/xdos9EzpPeFotIk52Y5kpoPb7f8p8M9IgFGPbYWMwj7KWoh
	+mJJPiwqcvublYv2XN6Qmoex4BHsNmOFtvRRiQ8UhrJsGHQ6j8oxZjdjli5DW7RvL
X-Gm-Gg: AZFdTZdsyAefclSBqS6VdnsLSe0155TwKtwL9iiRnfsbfEXsudYgB5MHLccq9eNgLeR
	qiUvK8B7zyX28u+62pdY7JDezImmT8a8eyDMFZJidbxWHGy61I7QFrG+zJDMFn1iRG7gGvHmoyI
	WapXE+RBnEzu24z0itpoRtHcOh+3kzSYkW8xwLzy7l74qM/H1B11sqCoqf1Ni1F89TiZyfXfIE4
	AThmjzdJWVVDQ6AaPJgr8NIZnRFwYeZ8BmfkvFdYnfVCfZelyCh4XLMT8IJZOUQ2N66tn0j3fQo
	Da2KGc7XUb/5vo+6np/qXhV8IkNLfzHu1QX5OV7w5ihYL3yUrSoHiR/wmCz/5iQJLaWNy3fkWgY
	bt/jvQTcud1slrmxl1dTBR7rUPRtGHJRAlSSBlLb4tTbcO71hT35zd8se/TJOdZt8xTAriZEXNG
	ozQXjWXPXrP6yMfT3VOFymhMuj/1A=
X-Received: by 2002:a17:902:d4cc:b0:2f0:25ea:8fb9 with SMTP id d9443c01a7336-2f47bc383ebmr9378065ad.13.1796947644784;
        Thu, 10 Dec 2026 16:07:24 -0800 (PST)
X-Received: by 2002:a17:902:d4cc:b0:2f0:25ea:8fb9 with SMTP id d9443c01a7336-2f47bc383ebmr9377715ad.13.1796947644254;
        Thu, 10 Dec 2026 16:07:24 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d99247bsm3103805ad.40.2026.12.10.16.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:07:23 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Chaitanya Tata <chaitanya.mgit@gmail.com>
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        Linus Torvalds <torvalds@linux-foundation.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Felix Fietkau <nbd@nbd.name>
In-Reply-To: <20261208181717.710199-1-chaitanya.mgit@gmail.com>
References: <20261208181717.710199-1-chaitanya.mgit@gmail.com>
Subject: Re: [PATCH ath-next] wifi: ath10k: disconnect stations on every
 firmware restart
Message-Id: <179694764310.3313214.9753713785620209992.b4-ty@b4>
Date: Thu, 10 Dec 2026 16:07:23 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX0VljdaR5G4le
 zCnPoxMtpgJBv+fpNMmxh/w4vYf/8kxf48AII/ojVMuo6v1YUR0ZMp4GIjT6mz7KkdaOX6zrYIg
 30kWnPBsQAYIeotkRevKJk8CB6GTzOY0pY4HQlab3svkgkwmnUIiVDyHF3iPQA6SUccZyo9A64H
 eLch5SRMrN0UxCVw57BIcG3y5W4PHH8L4gq1i9wnWRGvmKcvCYDBtcOaYzHewhiGRvsAQEs6wnz
 5YpvPT6YwY/nYFUjcCFQhOvSsKFzax+Os2OJ9+toS/IMd2FbXzv4KR/d0GNScMaBXklTuNHkrUS
 EKoBfe5cGAk1Dy4rJoOHqNGVM/k8WG6d7wEJ8TFH2FENMU1KyCfKpav9hX8jYIEhtDr4WZv51M5
 IAqw+drlHw89zpRql+FVcpClMR8Dt84XopeavuXqzfRjgUSrtMF3Gxi4dMLqrPccnTyGq/jZL+N
 1PQaB3qn8cInvIcf/dQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfXw7m0KaCaYeCV
 KBOjgBUhQ00GGlBFGQKanzDssBz7L17dstu2Xa6SCWRajTtzrhm+woO7D/g3gYTmlP5TcurC4bz
 feNtEP3W/ja/vVCrf57S2SXT1YqsnAU=
X-Proofpoint-ORIG-GUID: qjPXO5xV0mwH2lIwGI1DwYes9HXJxR5f
X-Proofpoint-GUID: qjPXO5xV0mwH2lIwGI1DwYes9HXJxR5f
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1b3ebd cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=IFBnJWODe1capqwpOEIA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_160726_993012_81129A2A 
X-CRM114-Status: UNSURE (   9.01  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 08 Dec 2026 23:47:17 +0530, Chaitanya Tata wrote:
> The firmware assigns the 802.11 sequence numbers of the data frames a
> station sends and, outside raw mode, their CCMP/GCMP packet numbers.
> Both start over when the firmware restarts, but the AP still has the
> old values. Its block-ack reorder window drops the frames as out of
> date and its replay check drops them as replays, so the station looks
> connected while no data gets through until it reconnects or the
> pairwise key is rekeyed.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath10k: disconnect stations on every firmware restart
      commit: eff7ba2cb5fbeb88de54159dadcebd686a956b80

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>


