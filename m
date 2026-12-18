Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609525;
	b=d+a8jczj/M0PRxii+gtMYp9rGGD/ey7FieQfTIBCcOLNMldnH7GkN8nziLPpIb4ZsFE7
	 yInHg8fcRfS8mFe/iWejCy/DGiI6viLkMmUQNZ11reAdtuJhARZ4yehHJgCAJsk1z+ZeB
	 GZWnFXzFT+Fd5r6MvPfxahiFNksZAbpHDgZG1rXAJ/UyLHd1RICg7abRxQ75pFTXrI1Dq
	 Mx+k2olNDkKWbrZpS2VHr3g2HwtGkRrtDNI8fUigX/XO0BQlUnlPqONoSBPt2MestZxty
	 jFc9L6LIqnBCwP9jOOlmGoiJKD7tWdyiWiZWw5+WJl2lE6kX0ZRaU7uK9tlR9yq80BQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609525;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=mZqSNA2T0KnNhDwFuz804tHEHLsmWpVp1DJriuXwdI0=;
	b=0a+eXxqqD6/5HiFf9ZQA/T2oon6WgUPy9KnWH/sdOMmDz/ig0MI54fphw/9HxBVUSrOB
	 TVRh+3TuwM4+H4UYS8eddOM4QpMzyomUTty8YtAJn1KV4umojqcngFjafl+jA4HLQSaWJ
	 lLKzj8UfAFNDBHNxJK/px/Km9+eElnI2YCvSAwdCjdT5631Hr5iMbFujQFwjGPka9/IKX
	 bp602G0++FKF2s7+ytrH2BsL2AO0lbnfr2ohHeByih6Y9SnAQcfNUvbcbiIIN1fkpNoCX
	 l62NtLdUGM+xfzw0TZTD1jXaH0AT9MFbqKVxPoVV9mZy1NFJIF+0y86qKVku06LejLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YAkuWUj6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.30
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010030.outbound.protection.outlook.com [52.101.69.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C21606A686;
	Fri, 18 Dec 2026 15:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40C21606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YAkuWUj6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bfV3XnaBXcij2+sKuGkyP+aFoROkgxQWdmrNcuF6M5rdWkCpn7prrnK2zRE3KhWMWhV/iLjWVn6mLfEdgPymp4tvA8npjsit3gd6db/xUI3XLkMDmBooQHGzX+pZiMSRlrHWlA5UyDVUQuvzcwc+RpCxH4q8zER/txBzGSQQFIMrfA+89e8T6geZyMijZDYRua3c+jknM6mW93O09+sWn9nkXykqKup0Wczd+YbfgwG/fgAUBoVcTAmoBuZEeFh6DTq0+twLCbL8QF2lKH/h4+6KJJ53b73j++grF/iCjTiyp36vGskAKD9/Ne1vyDn6hjJ2QfqLGrarBKaZd+wU2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mZqSNA2T0KnNhDwFuz804tHEHLsmWpVp1DJriuXwdI0=;
 b=Flujp3fDwbpuoRot58JHrT7KCb5hIOdXNRNlc/qu1QM1GfNpegw0vIANN7O7Zph5GAXxQZVy34Cie4U2t7W3n2XE+G5MKp5wpO5xGFJYZ0Ooi6ezMNs4C67erN1BWciPoSvnsDhs0Iq0/w0Z8DkZnIXHQ3uukQ/xehDWWLQp55uRHexEpP3GHVjyCNoILO9K1KhKuP6ISGs3Ch6jgIN0GuqyM+cdZ9Y0x6JReay7b/LjtWBwoji017j3yi3robRYs8cISqW7O2V9X9SHCl39SgYBGoxjh7GpVhv+ACFkgbb3qm5y05Ee5g4jDOA3xnbHWtCGcTwhnyKALGQCPmcy2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mZqSNA2T0KnNhDwFuz804tHEHLsmWpVp1DJriuXwdI0=;
 b=YAkuWUj60ykSqgkAtijzyZszS3A3YmY95c7BLzG4gk+78gM2TzUuh8KuYQBgTl4VWBAwpt7+zUkAMiqadQSGUdwXiVr2Iw2AGhGd1zrqjmgCKM+NVDHa+hHg1d4d0PB7kyeStXVCRpOxdxZ81OH7OzknOl1LyDiUGsCJJ85eYUFpoUFTYKvpoFriGwOGaTH/6rUPNpAUdVoQliG7Rw4zRSe3bydzGoplfj7FgHlVUpWKNvIibK4eZZCMEh6hGsIHs08bLp2r9BpTaRrIJ/AnvBOa2WwE0X2QskSDSILyS5gsDCLHnSEqBInmJnbZtpOAEt8SZ00UpA302ClSGDOEDw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DUZPR04MB9947.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 15:58:41 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 15:58:41 +0000
From: Frank.Li@oss.nxp.com
Date: Fri, 18 Dec 2026 10:58:21 -0500
Subject: [PATCH v2 2/4] NTB: ntb_transport: use dmaengine_chan_dev() API
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-clean_dma_chan_dev-v2-2-a34e6cb3656e@nxp.com>
References: <20261218-clean_dma_chan_dev-v2-0-a34e6cb3656e@nxp.com>
In-Reply-To: <20261218-clean_dma_chan_dev-v2-0-a34e6cb3656e@nxp.com>
To: Matt Porter <mporter@kernel.crashing.org>, 
 Alexandre Bounine <alex.bou9@gmail.com>, Jon Mason <jdmason@kudzu.us>, 
 Dave Jiang <dave.jiang@intel.com>, Allen Hubbe <allenbh@gmail.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: linux-kernel@vger.kernel.org, ntb@lists.linux.dev, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797609505; l=1050;
 i=Frank.Li@nxp.com; s=20240130; h=from:subject:message-id;
 bh=UyZTUlzBkimriGt9Eh2U+CMaNI2b1QGinYx4GR/Qosg=;
 b=g+llvgS+pvOI1kbMPRMWWroHybFRF/H7r8gR9bi9XV68iSX2qCM97Re0fjlfmILXmqX4kaObh
 dShbY01AJo/B52b1dyrTHAAtn8hztCLyB8RCmn9DFcrzRpfQgnmlpcy
X-Developer-Key: i=Frank.Li@nxp.com; a=ed25519;
 pk=I0L1sDUfPxpAkRvPKy7MdauTuSENRq+DnA+G4qcS94Q=
X-ClientProxiedBy: PH0P220CA0005.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:d3::25) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: ntb@lists.linux.dev
List-Id: <ntb.lists.linux.dev>
List-Post: <mailto:ntb@lists.linux.dev>
List-Help: <mailto:ntb+help@lists.linux.dev>
List-Subscribe: <mailto:ntb+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntb+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntb+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DUZPR04MB9947:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0a89bbe1-cfa8-4594-b92f-47268d2a8985
request-id: 274d0cd5-919e-492b-d65e-08df5d1fc940
X-MS-Office365-Filtering-Correlation-Id: 274d0cd5-919e-492b-d65e-08df5d1fc940
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|1800799024|366016|376014|7416014|11063799006|56012099006|6133799003|18002099003|22082099003|261021135927099003|261026130827099003|261022113327099003|261028144727099003|261022105027099003|261022075727099003|261022115727099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261102123227099003|261026121527099003|261021130227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	5jHXY9rvDE7rK0BHfMjbJ5/rF1RfOrh1UK3fHuaseJ1ep5gbTkzUcokKXVf6Hhn31ZylHZuAztRN9U8/BjxZo+Kz8mlUunapgL9D/bnAjucIWb05/bFzyjK+Uk5Axwr5OC5AP9eFOBVZAiUiA04Uig4djNwcJyGcOicEAQGAdhYxHy2iMGMBjLtfFf5W6GshGFJilvMRHeKUqstLftwuy1uX5yiO1Pot2R+rG6oKeZrxwogMVRBWItv2tLSbi+aSzGPIpHEzogGpnYJEnQ6l4WM40J6ukOWBzx9dvd2XYUNiw+fyWY047C1lhohDIAXlIgMkuwxZsMfQ/tD9yRiODydIGsJYnKfekmGf0sXiUH6zhVaIDLyufjam9Y8fGvmSYzxH5JbRkCqdLpj1cFVHEzIq1DNxi8HQEPSwLv8zmn0q6MACXmI+w0jFmIieiJHDcaxmWwLDCOncNWVRQ2Ud+Cw59TuPk2pl/XxQWTQseZyQvacyrsaUTDqQiqYttKj654PGmdFHL6hr6F3Tu7lb0rSAUz/n2VEqoVrbIYNDXhA19fBkGjmSNM3LXRiP0MRgKjtreyBaRkpI8SKYbhEA9TwrMkTTSWnL3iYNjh/+VQNvZExuHOeyMsXd3NfJpvTNUp7oYMq+gSHLBzvdoYsvF5TIclLlULrvxcqMCflG1Kw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(1800799024)(366016)(376014)(7416014)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261021135927099003)(261026130827099003)(261022113327099003)(261028144727099003)(261022105027099003)(261022075727099003)(261022115727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261102123227099003)(261026121527099003)(261021130227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NXBXM2JpUmtsTDhYSW5zd1dhMWdsekk0UE1JVDU2a1M2OTlidGZ0LzFObEhX?=
 =?utf-8?B?YzkwOXg5bWZVQnRUTGR1V0x2SUJMV3hoOHpKaVlFTjg5M2E3YUIvODdrS014?=
 =?utf-8?B?UjVvZ0ZRTEtGT09vTEJsTlF1OE9WQ2tUVEpxOUgyenVtRjkzSDgzQ2p1alN1?=
 =?utf-8?B?Q3ZJOUVqK3RtYUYvam1OR1gvODJQajdGTXo0OTVzb3F1WkpGMEwzYjFBYTcy?=
 =?utf-8?B?U1U1SnBOVDVyYnFlbzFEa3FtbWNIVUNyVlVDZ2o2eFA5b3I3cyt1RHk1MnJN?=
 =?utf-8?B?U00xV0xPTG9mYmpxcjVBeFFIRTU4RGkyQWNsL3YyT3dFMTRvMnJyWUwwbTZz?=
 =?utf-8?B?S2Y2TmhURTNMLy9adktoVWcrYjBKRjNzVGZyYzdiNmpEeXVFcGgwVkcwWHpZ?=
 =?utf-8?B?Ti82Z1pKQXEvYWpCSjF4b2FYcGF5K2NTUFdoZ25XVDNISjRUMWNHNFg5bnJp?=
 =?utf-8?B?N3ErUk9DMWxxc3NpSzRVNng3MDE0My95UE81NzdIRUxtSFRKelFRZDhxWUZk?=
 =?utf-8?B?ZFNvUU43cm1WRFVDRHhRelpUVjFzZEg1dnBGZE1RK05zUnE4aHBGOEpjakhC?=
 =?utf-8?B?VE1YRWpadkdUQTRtSW1XckJPR2huWjIwOVZHbjF5enFrU2VaSnJrRTJOVjhx?=
 =?utf-8?B?YU9iSE4vcktzMFNoU2RENEV1TTRpV045UktuZnZIbUp5Z1ZHeGJvN3FESmQ0?=
 =?utf-8?B?OGkxOUQyZVZxMVF4RkZ5WUh6ekR2dm54Yzl6amNlTGlwVi9Xem9GZTlXREZu?=
 =?utf-8?B?Z3Q2U2dkU0ZyWm9QQlo2S20zcW43N2FtLzZGMjlIcjJjUytWSlhzc3ozSGZs?=
 =?utf-8?B?T0czMHFHemZyTkMveVJxU1hVbUUzYTZXQWN3d1Z3a2RXdFBsNm1jYVNkTEl0?=
 =?utf-8?B?SThrcmpnU3dLZ3Fnbmw3VEpPbHJCWDJNb2g5ZUVJZnRUVlFDTXlIdW14dXVX?=
 =?utf-8?B?bnlkeTZ6S0JHQU9xb2lGMlVoNEJ4aDRRVmlDUlcyNjJoTmVpak53dkZNdlhE?=
 =?utf-8?B?akgxZ1N1YzRvajh3T05ORlNkcEMvNzlwZG9aWit0MEtNbGtLZlE3eGVNend4?=
 =?utf-8?B?V29tZHZDN3k5TmFwbVV4clVTNEhsb1p5MUJYN29xVU9lM2FtUmRiV1A1elQz?=
 =?utf-8?B?M29uVmthVnBtNkNtTndWTU5QVzB3RlhoWXYzdmtnU0t5Y0YzYmtSYzBhWHJw?=
 =?utf-8?B?VjgyMEdneTh2SnBXem5mUk9QMnZZdmhrblpXM09rTUdPd3Y1dy9WRkRJazhY?=
 =?utf-8?B?N0E4YWFzaHY1Y2tkV2hiY290TFJHYWNQcDRwcUdMV0JLaDlFU1BEUThTOVpx?=
 =?utf-8?B?M0kvTmZ6U0FTbnhsK3Axb244SWk0Unhtci93eFFtNCtOYnIzenRGc1BuZ01M?=
 =?utf-8?B?WEgwaWROdHArbTZUZkZ0Vjgxcm4yU1BEL0JsMGVqakU1a09UVFlzcktkUmZK?=
 =?utf-8?B?aEZzdTFZZXpRT0xlTjFhQVNCbjhBU0dDUkZQWnhUUVlJSEg1YUFFMmVkbFZN?=
 =?utf-8?B?S3FVVGNWcDQ4WkFBRk9vbTRTUEtUNTk5UVY0ZWl2WXVTbStURVB4c3BTK0hG?=
 =?utf-8?B?V1JlRVduMkQ4Y1BmV01xN3hsMnR2THdBT0xJK3NSWjgwQnBZSkR1d3ZvVFJQ?=
 =?utf-8?B?MmhyTmZwelVWbkJMVlBRNFA0bHh1Wks2b3VsTTVGYVhjeWEzL1hXb0dMMXNn?=
 =?utf-8?B?Ri8vNlY2SVozUU5vV054WXRtSTBUaUZpSG1CelFpS1hWV2c1N1RabFlzd1I5?=
 =?utf-8?B?VXhya0lpSll3bkxPV1RKc0ExcXM5dWtyTTAwVkx4Vjg0K096bWt6YkEvSzVr?=
 =?utf-8?B?dUU0c3BwT2szL0FQMWdWTGhpeGhCcElvQkFYK2h4dFlwOEFDYW1xVGRkNFJo?=
 =?utf-8?B?S2hSOC9sVHIyY3dHbUROQ3F2a2lydDhVSTdyek9zcXJ0VmRmOXVzUDNOdFpu?=
 =?utf-8?B?UTNZaXVqQ2I1bFZyZ2w1KzBYc2N3NDZHVEdrbGw4ZVJYZ3BNVTM1cFhvVllM?=
 =?utf-8?B?MjY3MlRoUUM0bUZrNnFmejhEWjJzVG93K0h6bmNrd3pDTURldWsvdUs4Y05j?=
 =?utf-8?B?dzJ4c3hLY05oU0FOZHlYL0w2b2V1Rk1VOW52UHhONVZxMTkrM08wSkRwTk8z?=
 =?utf-8?B?MjAxTS8zRVpOR2tGdmw5QWRLd09RZHh1bXNnbUxMSkhzSVo3WmlpMy9iTDR4?=
 =?utf-8?B?OGZxSU5acnU3VTFnMVFVMEYzQXJBbC9kSDhSTzFTQysvaGtndmQ0R3k0Z0FG?=
 =?utf-8?B?UUVVQTlNd04zeEJrbklmQ1FWSkMwWkl2alovaC9uM1ZVNFJ2TmRaTitlSE9j?=
 =?utf-8?B?R3hqSzZtMVFDenNITHlCVlBvblRmNSszZzA1Z1hCYUZnQWFFMFJzSmVPNzYz?=
 =?utf-8?Q?yZ+hjn0nLgGqnXroG+qnO596wqOzDXqQ2S53J?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 274d0cd5-919e-492b-d65e-08df5d1fc940
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:58:41.2397
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NTG64c39PrO0mZdVcJjc/+TsmgtjNgeO0QEGvkd7IRX8Wh8D1YLG3sljubgQUhtQzyID4SwMANz7zXr5xTuzJY5Lhpa6tm5Bs/LOCAYSbOXDmTOtK+MRLka2mpy8sJDY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR04MB9947

From: Frank Li <Frank.Li@nxp.com>

Use dmaengine_chan_dev() to access DMA engine internal data structures
instead of dereferencing dma_chan::dev directly.

Since commit 6ad1b49cc30d ("dmaengine: add union chan_dev for
dma_chan::dev for clarity"), 'dev' is being renamed to 'chan_dev', but
code outside drivers/dma still uses 'dev'.

Convert ntb to use the helper APIs to prepare for removing 'dev' from
struct dma_chan.

Signed-off-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/ntb/ntb_transport.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
index b336dfc96c1f5..43cc32ea45e1f 100644
--- a/drivers/ntb/ntb_transport.c
+++ b/drivers/ntb/ntb_transport.c
@@ -1999,7 +1999,7 @@ static void ntb_send_link_down(struct ntb_transport_qp *qp)
 
 static bool ntb_dma_filter_fn(struct dma_chan *chan, void *node)
 {
-	return dev_to_node(&chan->dev->device) == (int)(unsigned long)node;
+	return dev_to_node(dmaengine_chan_dev(chan)) == (int)(unsigned long)node;
 }
 
 /**

-- 
2.43.0

