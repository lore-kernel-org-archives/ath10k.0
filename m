Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A26606A31A
	for <ath10k@archiver.kernel.org>; Wed,  2 Dec 2026 03:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PUXEuEry;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.IN header.i=@OUTLOOK.IN header.a=rsa-sha256 header.s=selector1 header.b=WMg1FRG9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u0wCqbOXJMnm1X7Ck+sIktG/gr5aWnFQiHtrNsAMjxI=; b=PUXEuErywc+jhON7NvMxs3n38A
	tniJ0R1onNHxZKOLKBCO3jzCqkO6+tT1oHk1wpAIbtyocuzwO4zBKw+ngBbSsixOzo4t35/TKYO0j
	ezdIlpjq8xjHDrxkqVMIq6HE1m+KlF98lOM/i7Ag/kFQ9O6ZpdE3wtWqUM1oRtCxtE2b2D1HVL6SM
	p6RRc1hsvRMDxNLoGP8q8mYkwdwxewEzie4r+JXfiVgzSbzEVi2vI/DFfkDK8G5U5GBemBaQSRZTr
	of4IY+42Ht2Sh5y6PSemXWEMlBZqzqRa2OFRh9rjmjpJGtlsGDSWRzdnsBPDTXt0Dk8SbaJOgu7TS
	YI4qaOsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYalg-0000000A3sq-0vHu;
	Wed, 02 Dec 2026 03:12:28 +0000
Received: from mail-japaneastazolkn190120002.outbound.protection.outlook.com ([2a01:111:f403:d405::2] helo=TYPPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYalc-0000000A3sC-0Otq
	for ath10k@lists.infradead.org;
	Wed, 02 Dec 2026 03:12:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PcxHhyxpcw6R6aYvZ8fYbH3aLfu85CRmKSfxWAUj2XgW9T6uG4CM3qVWAVFncHeWMYS+4/4OO2Jwfn+1OFY+QmiPT6wEegcmhItwovXkl/ig3SAvD1pTRFCUspM3rophDLz/SFvdsUrjyErirVXYKngDf8xNYFmvr4jkpXd5v7w6PlsIs9TFpu+kpifWc+8Rb2l6Ct0r9J3xOB0pxV5znGzQbsREK+AaM36daw+/OtEtrX32bSszuz6uv34TjEkJZWBg8LsmzfF7ScQTNElnWe3fR8QYG50jGaq/QVMkS/kf72OK8tFfW5ARkhEY1x/Ge/RtR1IcBZP3Txw2mxD1tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u0wCqbOXJMnm1X7Ck+sIktG/gr5aWnFQiHtrNsAMjxI=;
 b=cMI+bsK3KlxQlsP3tqgBSgQcLdQOcCImZ5FikpFv64xns02MLjDcoPBeGQ3+h/uOD/KX6An69T3g8MpURgmrKH0mPQJGuMgxmMaEly+EI02a26KadS+I6p4p4Sp4SsyUA71Vs73UeKnFLBPDYk5kn+fU7l5Cf89lXh650IH4ObDdMiCqAeTb6gWdERjfoVR64aMKx65HEKX+C43fKDtzzO0RQk0IFRIeTachNOz5dBzbh9oaiDVPJsiqMGRI+jA/GrObfxIiXE/AD+T4TlX2crLL+8EW7mF04DMNmoR3qQ1SXhYM1f6fM8GMiX0+pMPNZwSNnpujmYwXeBQyDoPxnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.IN;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u0wCqbOXJMnm1X7Ck+sIktG/gr5aWnFQiHtrNsAMjxI=;
 b=WMg1FRG9dGnkPZJBL5x9ksYvWyN3xCdvN7sjTgJ4MtGydQqlpUrfwghC1C11N2YXJrmBzslOUaEaT5W6qgHH71wzCfoCqGITzFZvLHMJ3RloueAFeHy7mlHueoTw+a2I+9OBDxRZ2Vu9mH2L3/VcpBYIZQxqdgzaO/nDjfUVcy1v0UmGcIvqtJnxQx+veRFyXMuRPNwS3MrlgeZCN7YNO0NQJBblJA7N3B7ACu9oak7ccI8otrv0up9rKDiIZ8lP4lP9L8ZvCwmY8Zo3XWh4kJ60PElWBdlD+egCzNYhxVG7Terui8RDBVIHkEgZECBIWb00XE2FJaYWSG/k4/CRIA==
Received: from TYSPR01MB6204.apcprd01.prod.exchangelabs.com
 (2603:1096:405:53::14) by TYZPR01MB4920.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 2 Dec 2026 03:12:12 +0000
Received: from TYSPR01MB6204.apcprd01.prod.exchangelabs.com
 ([fe80::fb31:bf3b:597e:24e3]) by TYSPR01MB6204.apcprd01.prod.exchangelabs.com
 ([fe80::fb31:bf3b:597e:24e3%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 03:12:12 +0000
From: Shujath Mohd <shujath@outlook.in>
To: Malte Schababerle <m.schababerle@gmail.com>
Cc: Jeff Johnson <jjohnson@kernel.org>,
	linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org
Subject: Re: [PATCH 1/2] ath10k: skip quiet mode for WCN3990 to prevent firmware crash
Date: Wed,  2 Dec 2026 08:42:02 +0530
Message-ID: <TYSPR01MB6204A16FB0905F89B5A12D69C34C2@TYSPR01MB6204.apcprd01.prod.exchangelabs.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20260322124822.230492-2-m.schababerle@gmail.com>
References: <20260322124822.230492-1-m.schababerle@gmail.com> <20260322124822.230492-2-m.schababerle@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0032.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:178::12) To TYSPR01MB6204.apcprd01.prod.exchangelabs.com
 (2603:1096:405:53::14)
X-Microsoft-Original-Message-ID: <20261202031202.8733-1-shujath@outlook.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: TYSPR01MB6204:EE_|TYZPR01MB4920:EE_
X-MS-PublicTrafficType: Email
client-request-id: c76ed83a-e51c-4360-80fa-326c23e4a963
request-id: 90864872-f92f-451a-63c4-08df50220e9a
X-MS-Office365-Filtering-Correlation-Id: 90864872-f92f-451a-63c4-08df50220e9a
X-Microsoft-Antispam: BCL:0;ARA:14566002|19110799012|24071999003|20031999006|12121999013|55001999006|24021099003|25010399006|39105399006|260925184616899003|6090799003|5072599009|23021999003|15080799012|4140399003|30051999003|8060799015|41001999006|40105399003|440099028|26104999009|3412199025;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?MXgyb3ExOTloYnhSdjhXR1ltQUR5UnpaZGJiUHcxMFk2U25DdHVnVVRVV2xQ?=
 =?utf-8?B?cUs4OHQxU0xzTUFrNnZDdm5zYlZaK3JLKzVCdHVrZ1EzQ2ppTnpVdlcxMEtJ?=
 =?utf-8?B?UGtsZ08xakoydGo1QlhRSkNZZ2tsbEVPL2FFUDJPaE1uM2JjSExhdTNTUmd6?=
 =?utf-8?B?TzhHbk1jT0N5My9wNVlaak8zRWZ6TENoRXhvcG1lQ2ordzY5VGhjbmVGM09u?=
 =?utf-8?B?QzlPWld1SVFwb3B1V3pjbzBrL1l1K0M1NFVadG5iK00yQ3NCQVk2akJZZEdE?=
 =?utf-8?B?MDBrVG8vUlR2TjYya1hzM1RtY0lTNDF0VmJXSHFVTHhFTnBCNkEwR1JtZ0lE?=
 =?utf-8?B?bUg3N0RLTWxtdHVGYUNiUEgvZjRDNUZiMTZXc21ZWmtqVzFiVk44QXRYTlQr?=
 =?utf-8?B?UllFT0I2ZmVlSnJjNXhRcjljNVFDM3drNlF1WW11dXR0Nm1WYjhUOGNtMFhJ?=
 =?utf-8?B?M0IrODZIYzZZL1NvN3ZUU1FHOTdSd25tbVY3ZFBHek1WWXdVaEQ1NUp5UE9D?=
 =?utf-8?B?bFFhMERxeCtacjBEUDUxTlUva0RDNjVVaUUvNU90bzVoanZQVitxOXpFWTNY?=
 =?utf-8?B?RmVTK2NBNXZqTHdFMDArV25VeTBLMUltdXhRUHFDYUxTQ0haRHlKS3hUZ3cv?=
 =?utf-8?B?bjM5M2xvMkxVRWtqQjhQZWluVlZ0UnhSODJ5KzNPVDJVVUpWZXB3YnhMRHg0?=
 =?utf-8?B?R2gzR2VzK0E2QUxhWFFXQ0t5WEpINXNrc3A3eXhjek9SWFdZaHhnVUh4WWR0?=
 =?utf-8?B?YTJxeEtzVkNkSFY1Rldmc3ZaeVhyK1Y0YTM0b0UwVGxLdVVXYTU4WUZYRmN0?=
 =?utf-8?B?eEFQWjgzVy9Gd2JwblYwNEh0bElLdTNOcGhqeVdvS2RuU3c0VlAwdGNQQlgw?=
 =?utf-8?B?T3d1ajJyYStDK012eFQ5MHNtWVV5VEJ1ekY4cXFzSk1hNXJwYU1FMWZOOVYr?=
 =?utf-8?B?S3BzYzNFQzFVTW9XZ29LMHdWZjJvd0ZLUTdFZTdxcHg3bnl5TS9UTnVhQkhX?=
 =?utf-8?B?WmVLQ1dxZVBuMUNyY1FyUE4ySlR5Ym82aGlCUVFWcXhQeHIrN0ovTFM3cndS?=
 =?utf-8?B?YmdVLzNBa2NCRDMwQnB1SjE2SmhybmUrcHovdlkwZG5KMy81Qk1UNUVxa0NS?=
 =?utf-8?B?eTNLMkxLa05VamtsU01XMmhRaUpRT1lPVWVTUUFkVjB2UlZxZWd5d0NNckVG?=
 =?utf-8?B?VDY4WU1zQTkvNWx6L2U3RkNTdHppOHlMRTlxUndJYmdYV0N5VkF5eVJvQkI1?=
 =?utf-8?B?UU1DSWh5MEt5UTZjaituRXQ4VjY3elVmbVdTR05mOEVmWDZTNE5UYU9FQ0Z1?=
 =?utf-8?B?RjFtNHgvWDk2Lzd0UFhxbm1XZjlnQTVKOGNVeGllZnBUZEwrc094K0JUQ256?=
 =?utf-8?B?ZGowSEdFZmJBWHJYVUFtRG1WcDU5NDlGNWl4aXRqU290UTlXTXRCd0NWWGdJ?=
 =?utf-8?B?bVBMd0t5dGpGd3NoeE4vTkhxRnVTZnZoRUd6dkxQTnMzL1BqU3pZT3p5VGFu?=
 =?utf-8?B?cFg2dmZjYk1jMVM5cWpwQXE2WFdLTVJPRy9pMmgzeWhVWHdwblpsY2Ftb0FH?=
 =?utf-8?Q?rtzy0Yi1MZk3JyNV0HUFF5jMs=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QTM4VFBMRU9meWJpWHZvOEVhSUIxUy9nNzU0SUY2Z3pVZmFFemRyTTZUNExM?=
 =?utf-8?B?NmRiQ3ZXcVlBWHhLY3VoT1IxVWxEWXlaZUtjUnpNeTBRMlVJYzBlcVBwdFlu?=
 =?utf-8?B?b0dDOFRPRU9sOURXVVdWZ2ZMWmcrUGxXVUl0NGR5WGdkaFB1N25ZVFYrcjVp?=
 =?utf-8?B?QnRkVlkxbWEwTnluUzlISzJ4QTE4cHI4aFhvdFpVNHdCb1o1VjNiT3Rwellv?=
 =?utf-8?B?WHR4Nk4rbWxFOXZaS3N6TFJMOVI2c2xHZUFPcU5YanREaE54NTlvWUZrbU1E?=
 =?utf-8?B?MFRLQ0hHR2tNT2p3NVFLNnhMTGRLSlRTcEV3MWV6dDF3dDYrZ1NvNGtvRzQ3?=
 =?utf-8?B?T3FQNERtcStnVmV6d00rMkE0K0VkYVk2VUNydEczN0hUREg1Ukw3V3Y3RzJH?=
 =?utf-8?B?VTcvMG9DRHQ0WWhnM01FbVJGK0ZaYnZMSzRINEVJb3B1QVluTVgxUUhCT3R2?=
 =?utf-8?B?MlN5OVg0bCtuVXdPR1F3Ylp4cW1xcExIVzlmZVVOeGVXLzdkNUs3QWU4U0Jv?=
 =?utf-8?B?Si9hMW9najZCRDRVNVU5V3B0RDhKcVZuUHJES01jK2Nlb0d1U0E2Tms1VzR4?=
 =?utf-8?B?U2pJdkcxL2ZIMitrN3F4NkprKy91RUtDQWJTT1NTTGtla1c1bmtaSStMb04r?=
 =?utf-8?B?THp1UlJMa0VPcUM4STRDR3RVSWFLSnV2UjdSR2N2ajBYQkVZK1ZtKzhMaVJx?=
 =?utf-8?B?c1RzNGo0Z2tjVzJESExEMkxVZ0JLMEs1N2xCY1V5aElrbWlJUW1yQXA3UWNa?=
 =?utf-8?B?MHBhQ0xURlQ1R0x1T2N5ZEdLMHBYWnFCOXBjdTZrdFlLUFVCUGhOd1A4b3Vm?=
 =?utf-8?B?RWM5WXIzNVZqUURVZ2dGRWhHRnVpNWZXc1hZNWJVRkZYWTdqQzlQZ0N2OTNB?=
 =?utf-8?B?S1BNcVRGTTc0ZDUzU0VWeWl6aXgzOVRLdFRvZjdBOGtwZ0V3SU9raENZMkJZ?=
 =?utf-8?B?eWMxeTgvZWlxTVpqbXc2QXQ5S0hNZm1Yd2VYNUxwWDhnNzFCNFpCL3ByY0dB?=
 =?utf-8?B?ZVRkRDVJb0t3dERGQ1BYSm9FUmtwd1FySWwxUFpYU3hjMjdRTFUrb2tCaU54?=
 =?utf-8?B?WWZPVGE4eWkzdWpmc1RUaFlEbjEvc3NPVWMzMUtmUmZkeVhmQzlwSUVzdVBH?=
 =?utf-8?B?elNXVlRodlVHbUM1MkpMUVdXM2ZiRE42SHpSUzlVSVd3VjJLckozZWFZK1o4?=
 =?utf-8?B?em1MczVFUHJhVnMyRy91dW5jV2ZEaTEvUnhaZEx3K3Bmbk96L25uaFNtemRT?=
 =?utf-8?B?R1lEc1E3ZVU1RHFDbVltYXFWT202RzByb1hmVk9hWWVKaS9tTUliYmJpYkRh?=
 =?utf-8?B?VURtcHNoTGh5dVZocGt0Yit1cG1VSCtTdEhCTUh4SWZ3cjJuLzYzWGhZSkJ0?=
 =?utf-8?B?bWYyWHVOZE5EcEtSWGttaVhiMXF5aVBTbkR3UVloNUt1WVRaWE9mNXhVY2VN?=
 =?utf-8?B?WmhacG1QY0k1NG5HdS8rK2lWZkxwL1Raa0lNYThoc2xjOUZLSlJpWFRscGRv?=
 =?utf-8?B?VTNKSzdnajZEcWJlcEdjSWJYbmorczBtMjNZZW1qMzd0dlYxSEkwMUZhSEVJ?=
 =?utf-8?B?ejFhOFQzYnlzWDZPUkI4YVc4dDlHSVNLUUUyb0EzTjB6MXhXN2cxV2M4VTJs?=
 =?utf-8?B?dlNtb0tndGJma2hTeTZQeUtIYjdLU0lEYTdIRXdGRU1ibC9qSS9pSnJycDRW?=
 =?utf-8?B?bUtRUFd2VEZ5RmlXT01uandpcmdVc1R4WVRQUVBtZlRvd3BzaUZkanlQRVVJ?=
 =?utf-8?B?TTlneXZWeWRSWmZnaHlPMFBQK0lVRnRsTXVic2ZaUjNFTHBORVYySTJYa1FB?=
 =?utf-8?B?UFUzSlBCbzFjUGdnVDdYbitWOTRCSlZWU3lLN3NqYlRMalN1N24wVG9ScExm?=
 =?utf-8?Q?NdbG/kzZjrUDO?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-3e488.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 90864872-f92f-451a-63c4-08df50220e9a
X-MS-Exchange-CrossTenant-AuthSource: TYSPR01MB6204.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 03:12:12.0379
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR01MB4920
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_191225_403674_8021DC9C 
X-CRM114-Status: UNSURE (   4.41  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Malte,

On Sony Xperia XZ2 Compact (apollo, SDM845, ath10k_snoc) with
WLAN.HL.2.0.c12-00010-QCAHLSWMTPLZ-1 the same crash shows up.

Without the skip, WMI_SERVICE_THERM_THROT is advertised, quiet mode
is sent from ath10k_thermal_set_throttling() during ath10k_start(),
and the following STA vdev_create fails ~12-20 ms later with a
firmware crash (often taking MSS with it). Probe-only (no iface up)
is fine.

With this approach applied (QCA_REV_WCN3990 early return before the
THERM_THROT check):
- wlan0 comes up without crash
- STA and P2P_DEVICE vdev_create succeed
- NetworkManager scan works
- 0 firmware crashes across controlled up + NM bring-up

So the old THERM_THROT guard is insufficient on this HL.2.0.c12 build
as well, not only on HL.3.2.

Tested-by: Shujath Mohd <shujath@outlook.in>

