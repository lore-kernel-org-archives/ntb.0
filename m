Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797538620;
	b=XFfnnELFYCBzQKlROZL7w+f5fELfAZQBQfa/FnuphDjuXZA3tLs+mV/fNgmKra4WN9CN
	 84/9fYwWsqmpTeX0PYS31JIuDsRPEOQTYbLtG6H1S5i+9RcqxSS4aoE3o/5B0E0EbAK4p
	 VpX3zCiLBcaQCT0vPSDzkIfnhw/7w6GhnXnwIjof1rHSHMCS0/xFaloHpp6PtQKjJMLnt
	 C7qNTkI5fBmdRB29VUaBLTW3b+UG/BudEBfnI6ctFwywImKpIEcAVkkdeuiLHeWOTVhPG
	 UMrrOBWLUOrbxwghS6FYVPfKdwqfbT2pLlElRagD1vExmGcMU2AxHqWHJWriU0dHW3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538620;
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
	bh=sb1txEVcosusnawPghrI7gGaA+3beT7CjJc57mwivNE=;
	b=HLu8EV6y30xBQ0tGcT13Iz+klZG9odiNiyPzNRpavv62DuomuZthiguVrQCFUDYJNtdX
	 jKs33giKHkmWWutuBEJm+FMAuxMlvxUsQrFTsQXrz8Lbto251CG/EB0Yn/5G4iU0Rojaq
	 P424q8fSaiVxviMyYiaAG8wdGQRncaT5UYNmxm6qbqGdFE388tVEzFZxzy5ubR1L4Sg3T
	 n2FCjciTTbjqtZuDUxVzdx+fd/+zc+J/dDNHyUqrBs63lrEYxOLKflo6MJ8CMsT0v8qxx
	 /4Z0O7BWVlyqAVvX/BHnp6KqbNxlN8502ANThfYQZtoNpUf5ypfDTDJrKfvXDpF6qUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=QjptgtUa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.18
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011018.outbound.protection.outlook.com [40.107.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C039606A683;
	Thu, 17 Dec 2026 20:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C039606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=QjptgtUa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IbgxxHAJsJEDVQGRP27KQx3ou2q1qvDgnVhIn8VI1lbiWAhUNyiXVWW2uvPkLvJWPt5PbegfC9SzZ5B+d02f9e0JQQF8Crv9R7eRipi2XrC6jXWYomFxtvMjswuvQuz6AUoiqMEgJzZFVA0R8HQjMtX4w7EmJN4DgKkb342rjQj3bpH6ttoadaXX12eSO+kgCmv3C02SE4ioFzV69VHN4FDVXstyMZTYQqmz+JGZZGgNklJp2+pFrHvm6rli6OzI5fYiLegP+v86o6IU77d7/PmxcRotSYZNTqUb/21swTW1Bn8Wu0/Qz9XgnxzbexYjJWNFIhlAHSIua/hs1LJEQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sb1txEVcosusnawPghrI7gGaA+3beT7CjJc57mwivNE=;
 b=ePrR/0BofEVAPm/PbpyFIZzfc0cfVaoCpG8FOPigWS2psqFWuZtVEqGm5pwYlu11LhFJd0fGOjxT23+oIJYxBLEbrW+WT4JMAQEL8FiDVlq7JNSrIW1OpvHy3szYbko3RPAxGqCVy7HXD+0KylqT/wVjFHnkrgPF3XU/oa36whkhpywICk0Sk0kzAwy6RaUUEpA/a5jchTjiy2nuMzMbrahXu+9HGDigglPMWDpxykQrN2u7bK1akuA7X0W27tK59Go2KFspzi4rp0p9kduT+WGcWaYH09sFXSt9N8rM8BLIpPyjnbN7BrgEOhP41wp8aByuHJxiIIdYY1ea65rmSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sb1txEVcosusnawPghrI7gGaA+3beT7CjJc57mwivNE=;
 b=QjptgtUa64ML31zhoVJyzTVMCUmH6/vP5Wr5YfJi9K/KFU59yettgp+68+eBRPn/p5r+AwTmizoj7EaHX/Mh9A2yBFO6jFMbIUmaVq3OFayJcSYVEgflBqul8+Hts4zyeV2ntYjaFLEsomIHMVs6EU9gstirfN44Qz8LwCaPgmNTUQV4Qr5hrp3DzevQACg5oqlDN83ttXHIuI8Lz8niTkMlKpSg4Z0nQ842LuhSCwVqnEyQvNwBNW/SRNjiTiH9isjCF8zjCyXweRK+9Kn2cNVmd9HfhqZZGnDVP/PzvraVztaJEHZFsQIKgY2LGHS4Lkix8LA6PQgwgzThgJrwjg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DBBPR04MB7706.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 20:16:55 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 20:16:55 +0000
From: Frank.Li@oss.nxp.com
Date: Thu, 17 Dec 2026 15:16:41 -0500
Subject: [PATCH 1/3] rapidio: use dmaengine_chan_dev() and dma_chan_name()
 APIs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-clean_dma_chan_dev-v1-1-9c8c428984a8@nxp.com>
References: <20261217-clean_dma_chan_dev-v1-0-9c8c428984a8@nxp.com>
In-Reply-To: <20261217-clean_dma_chan_dev-v1-0-9c8c428984a8@nxp.com>
To: Matt Porter <mporter@kernel.crashing.org>, 
 Alexandre Bounine <alex.bou9@gmail.com>, Jon Mason <jdmason@kudzu.us>, 
 Dave Jiang <dave.jiang@intel.com>, Allen Hubbe <allenbh@gmail.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: linux-kernel@vger.kernel.org, ntb@lists.linux.dev, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797538604; l=10456;
 i=Frank.Li@nxp.com; s=20240130; h=from:subject:message-id;
 bh=3aUvmbbu+KzMQQnaEw771TTerDE4pPvTX1CNZlYhaBs=;
 b=4bFGHEsCalSCFgGqG3CcW6AMHEXoZYtBpHqlSZdzK5NSvkBtGgqtf5LK18kzQFjMmi79NYKBe
 vK71Go/UAD8CcXowuFgtRS0h8p/7gX5tFFcGSQ6UmPyi+xSIV9/MeaT
X-Developer-Key: i=Frank.Li@nxp.com; a=ed25519;
 pk=I0L1sDUfPxpAkRvPKy7MdauTuSENRq+DnA+G4qcS94Q=
X-ClientProxiedBy: PH8P221CA0007.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:2d8::25) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DBBPR04MB7706:EE_
X-MS-PublicTrafficType: Email
client-request-id: dc5af2df-40ae-44d2-87c9-4bff04a7741d
request-id: c09718c5-4ed6-4717-1694-08df5c7ab1df
X-MS-Office365-Filtering-Correlation-Id: c09718c5-4ed6-4717-1694-08df5c7ab1df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|19092799006|366016|18002099003|22082099003|261026140227099003|261022075727099003|10067099003|261009221227099003|261021130227099003|261022105027099003|261022113327099003|261021121427099003|261102123227099003|261009223027099003|261026130827099003|261021123027099003|261028144727099003|261021135927099003|261026121527099003|261022115727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	ELlfeDHc+/CPLe4gJ1BusX3b0dm3zlqknsn7r6f21ejcAu+eTOKjQd41Z2bpjA0gnPdWNE/3+XWK7vALlM6ax1a/7wmbZzpMkzhcaktp5KFkXNp7i4OIJHv/ymFQoSrPfF9YjR/uaYkEOB9O4SVwkbIg53OVPmCfPaeMJn3soWA4LpytiRXvy1LuReN0dTZFb2g5uVe6Zjnms+Pc+/qSUSatLfvccBomTBp2GODk29/zTnIm9FpWh1KTFUR3/hydP3kB/dVX0MlqHahGL3e3h9bI62Xtczsj/UkjcFOZz7r9cWy+fMzlxkgg1hog+oBxovfO5lisgalqKISUXBdc0QcNOSzi/TJmhvaaZRrSj58TsyLL7DKlZQP8RpoQ7nOWAxRs51gMIeNaSpiCK1wX1gqnJJgcach3qS/PmhRgk1dxjuSXOSvniSmOxC/Tz29wRPp/6FxqO7Ynks133/YQrd2hGbmE0NLzlrNssm2k1VMI7JhDdb3/MlixwH7FM4YOE6B0oKykqxWVns8/TTsjZRR57vdFnRW3g6/SId7aoEcxzhvxOjgmFsP01T2PnaqkMqd6Zrhi1g2PtNWu8KZLngn6zPyyQxqG1YX6cPTdzv2mqcaDbIXyF9KYHnUGh6PKjsSRBfw5Vu9W0faKU3aS1J9VEdxfCzVGVXQyx0HuSns=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(19092799006)(366016)(18002099003)(22082099003)(261026140227099003)(261022075727099003)(10067099003)(261009221227099003)(261021130227099003)(261022105027099003)(261022113327099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026130827099003)(261021123027099003)(261028144727099003)(261021135927099003)(261026121527099003)(261022115727099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UGwxNTFWSDg1RzFjVXRXc3VyZ2JWMUJONEpxODM4TUtYaUFFZkdzQ1BvaTVm?=
 =?utf-8?B?U2YwTFpuVXZBMUdmZmhkUmJhUFVQRHlBOEpsN0ZlK3NPekRTMWhjT2wxWEk1?=
 =?utf-8?B?RDF2SnUyUktTMEcvQ0NybWdTanFTcUxtT0VvazRCS1h2Y2RoVCt6QlFpY1pB?=
 =?utf-8?B?VlltaG9pWWhNblkzSmNOc2NrV0c5Q1YzNkZTaTlPSCsvNEw1NUtrZHJKUWJN?=
 =?utf-8?B?NS9zSlNESnVDd0RRTXp6N2Rzb1BiMUJqRW1jMEV2OW14Q3lQaWFTSnpJOW1o?=
 =?utf-8?B?MTN0bkZIRHJPYVg4TGQ3b2FRRTJkcC9BR1JDM1FUZ0J0N0t4M1VDOW1DNVA4?=
 =?utf-8?B?dlRXU0kvZm1JKytxcTNPaHJlUmVSTXhCenFXYzB2Ri8rRDRMOHdtTm1TZ0lG?=
 =?utf-8?B?OGJSK2dnb2I2MTZWWnA4UWtHVnFxNlVkM0d6NURPS2t1QktkT3U2aU5rS1po?=
 =?utf-8?B?YURKUmEzcXIwTEZmVjFYQWp3UWw0VFJlQTV0S3YwcFJQa21sUGg2ZCsrRGE5?=
 =?utf-8?B?eGNlNWFGYVJkT2l6RXh2TmpPc0hjY1FUV1FEQTlDSUxaaGdES2tDYUEvMlZ5?=
 =?utf-8?B?YVAveEU1RHMzSGloZEVYQ2tlcXBhbytYemZtM3RuZjJEYTBhT2xtWm4ydk1L?=
 =?utf-8?B?NHJVOXYrR2xnV09vckc1aVZ3QWp5aERWYVNsTjByQ2dVeGpLRnd3SkMzaVZX?=
 =?utf-8?B?RWQ3KzN0aUpPMjR5SmlMOHNwQ29UanhXdEQ0OVdvRGFabXQ0Mm56TlBjRFRV?=
 =?utf-8?B?UXM4RWQzd21Lc2hRRE9XYURVeXhncXQ5Rjg2djVyKzVyOFNGVEdEYnRiU2pF?=
 =?utf-8?B?WHBYalFUQVZ3bGxHeDdZc3EwK3ZZUXg5R1BNSDl2UHM1OUM1VVZ6OXpmc1ZB?=
 =?utf-8?B?TWlhK3pCZFg1bnE5N1VPNEpVd3VZcTNOcDNJbDgwOHN0clJwOGpBOHFEaDVV?=
 =?utf-8?B?Z0dxOUo3cXhmazB1enhFRGtTeDA2TTg5ZWd1R01mUU1ObDJKZDZFemJTanI4?=
 =?utf-8?B?bExidlo3aDF5TjdTUzJaZGxYR05hWXRHMUtoNE4vcGVkY2RmMkJhRXlBdUJG?=
 =?utf-8?B?dG44blFjb1c3bXNKYWN5N2NkVTB0YmJuNTJhdG1hdzdSem1DV0Y5cTdSL3Bl?=
 =?utf-8?B?L3FxbEgvSFpIekFyUnVtdWxZcFIwOE9KaDV0UkJVSVJsWUpva3pPbTJRWVFB?=
 =?utf-8?B?a0hoamxmVVBjVFM3aTJ1TXZ5L3pUQWc4VDlscS9aUGlJdU41bkFFb3VtNDlH?=
 =?utf-8?B?SDJJY1RMQ2ZjR2pXQlBmK3NZMnBhOXBTQXkvaXFoTUhOYmlIemc5NVhKT0RO?=
 =?utf-8?B?T1JITWFvQTNLeEpWcDh2T3lOK2tpSFc3b2thUSt2NnkvYmZUWFY3dnJCeTM1?=
 =?utf-8?B?aWl6b05CMGZVNWhnN2E5eDVqV05JK1NhbGpwVDF0Wk5sMnBZd0txTXR6Q2M1?=
 =?utf-8?B?MTVvUStIRXZwSlZuQXRrSGRiMTNETHJHWTVZRnEyczc5eTFFY1RGWmxMbCs1?=
 =?utf-8?B?NGUvK0pPV0xEaUQ1Ym5INzlJaHlCUlhrWHVnUkl2S1dMQVdoQnNKcUdDM0ZU?=
 =?utf-8?B?eElJTnRJem45TW5UR3ZsQk1iK1dNLzdyV3Iydzk0eFJCRHNJbms2eDJ6dWgy?=
 =?utf-8?B?T0R2Z1ZmZml3dkZLR0x6Y3FYNG9La1pRTHlUK3Q1Y3l1cDRKQlV0dVoveTJl?=
 =?utf-8?B?L0M1YU1tY09zOWMxWUFsd2JtaGl3bFFVUG05dmIyQzlxblQ3MXFpVFFNSVFX?=
 =?utf-8?B?VXpValFwS0VFRzg1QjRsOFVIemUxK0g3bnBDSWtiOXFCREVrWmZSQ2M0NEgz?=
 =?utf-8?B?aldoQm5HdFVFMFBwQVRWUlFvRTdIZnp4Tlh1RFIySHhxRFVOMFpHNTAwV09P?=
 =?utf-8?B?OW14bllMTXRWTTBCTDVJbVo0ZnFQM2RqWGJ2YXNPSi9KZTRZaHZkaENEZjEy?=
 =?utf-8?B?Ykh0YS9NMU9MTTMwOWRMeVdxbUhuMkRwdUFJOUpST09KNlVkYUZJQy9TdnQr?=
 =?utf-8?B?di9xM01ZWTU2dWpMTUd1ODVxb3pRQmZodGo0SjVGMklxK1pJbzh5ZWErUkJO?=
 =?utf-8?B?QmUzRzQzamdOcVdqTE1WRjNKaGlLTDhPNEk2UkU2V3grVUE2R0Q1R3lwVC8z?=
 =?utf-8?B?WndBTXlyRCtXN2xPS1MwelBkOXFsazVKNGxlQjl2ZHU4Y0NXeE9wUjk0cXBr?=
 =?utf-8?B?T2tIblJpRnBadm8rNnFiYTh5YzFpZHRBS3BZVzVQVFZJWCs4bDFkWmttcnBV?=
 =?utf-8?B?Vm42dks4dzJsbmRnUjFGNmRnc3NSS3BUZUxrcXp1bmtiYTc4b0NoSHFPM29n?=
 =?utf-8?B?dEtYZmNpeVordW5sZURDTk1OYnQ2M25RUHhhV3ZYZUR5RkIzTXpXb2V3NUk3?=
 =?utf-8?Q?UX2uP50KJTsnlKc6QSF+jczLgQANWMph3cCgL?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c09718c5-4ed6-4717-1694-08df5c7ab1df
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:16:55.0488
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hVWUhVguc/ry6mMhCpb1jFkcsuhFquqrKMYwncWIssvcDY1mYPge+4wyHaEruHEu1YMlGP2llv5/LZVWT6oUK/qJ8rWpay9KoxhQJ7020sAiPeEt7q+T1RFw2az5CAXE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7706

From: Frank Li <Frank.Li@nxp.com>

Use dmaengine_chan_dev() and dma_chan_name() to access DMA engine
internal data structures instead of dereferencing dma_chan::dev directly.

Since commit 6ad1b49cc30d ("dmaengine: add union chan_dev for
dma_chan::dev for clarity"), 'dev' is being renamed to 'chan_dev', but
code outside drivers/dma still uses 'dev'.

Convert rapidio to use the helper APIs to prepare for removing 'dev'
from struct dma_chan.

Signed-off-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/rapidio/devices/rio_mport_cdev.c |  2 +-
 drivers/rapidio/devices/tsi721_dma.c     | 60 ++++++++++++++++----------------
 2 files changed, 31 insertions(+), 31 deletions(-)

diff --git a/drivers/rapidio/devices/rio_mport_cdev.c b/drivers/rapidio/devices/rio_mport_cdev.c
index 9a7eec12a259d..b7d4952351c6c 100644
--- a/drivers/rapidio/devices/rio_mport_cdev.c
+++ b/drivers/rapidio/devices/rio_mport_cdev.c
@@ -696,7 +696,7 @@ static int do_dma_request(struct mport_dma_req *req,
 
 	rmcd_debug(DMA, "%s(%d) uses %s for DMA_%s",
 		   current->comm, task_pid_nr(current),
-		   dev_name(&chan->dev->device),
+		   dma_chan_name(chan),
 		   (dir == DMA_DEV_TO_MEM)?"READ":"WRITE");
 
 	/* Initialize DMA transaction request */
diff --git a/drivers/rapidio/devices/tsi721_dma.c b/drivers/rapidio/devices/tsi721_dma.c
index 52749f1d2a11a..5457ba07cf4c4 100644
--- a/drivers/rapidio/devices/tsi721_dma.c
+++ b/drivers/rapidio/devices/tsi721_dma.c
@@ -72,7 +72,7 @@ static int tsi721_bdma_ch_init(struct tsi721_bdma_chan *bdma_chan, int bd_num)
 	struct tsi721_device *priv = to_tsi721(bdma_chan->dchan.device);
 #endif
 
-	tsi_debug(DMA, &bdma_chan->dchan.dev->device, "DMAC%d", bdma_chan->id);
+	tsi_debug(DMA, dmaengine_chan_dev(&bdma_chan->dchan), "DMAC%d", bdma_chan->id);
 
 	/*
 	 * Allocate space for DMA descriptors
@@ -88,7 +88,7 @@ static int tsi721_bdma_ch_init(struct tsi721_bdma_chan *bdma_chan, int bd_num)
 	bdma_chan->bd_phys = bd_phys;
 	bdma_chan->bd_base = bd_ptr;
 
-	tsi_debug(DMA, &bdma_chan->dchan.dev->device,
+	tsi_debug(DMA, dmaengine_chan_dev(&bdma_chan->dchan),
 		  "DMAC%d descriptors @ %p (phys = %pad)",
 		  bdma_chan->id, bd_ptr, &bd_phys);
 
@@ -112,9 +112,9 @@ static int tsi721_bdma_ch_init(struct tsi721_bdma_chan *bdma_chan, int bd_num)
 	bdma_chan->sts_base = sts_ptr;
 	bdma_chan->sts_size = sts_size;
 
-	tsi_debug(DMA, &bdma_chan->dchan.dev->device,
-		"DMAC%d desc status FIFO @ %p (phys = %pad) size=0x%x",
-		bdma_chan->id, sts_ptr, &sts_phys, sts_size);
+	tsi_debug(DMA, dmaengine_chan_dev(&bdma_chan->dchan),
+		  "DMAC%d desc status FIFO @ %p (phys = %pad) size=0x%x",
+		  bdma_chan->id, sts_ptr, &sts_phys, sts_size);
 
 	/* Initialize DMA descriptors ring using added link descriptor */
 	bd_ptr[bd_num].type_id = cpu_to_le32(DTYPE3 << 29);
@@ -153,7 +153,7 @@ static int tsi721_bdma_ch_init(struct tsi721_bdma_chan *bdma_chan, int bd_num)
 				 priv->msix[idx].irq_name, (void *)bdma_chan);
 
 		if (rc) {
-			tsi_debug(DMA, &bdma_chan->dchan.dev->device,
+			tsi_debug(DMA, dmaengine_chan_dev(&bdma_chan->dchan),
 				  "Unable to get MSI-X for DMAC%d-DONE",
 				  bdma_chan->id);
 			goto err_out;
@@ -165,7 +165,7 @@ static int tsi721_bdma_ch_init(struct tsi721_bdma_chan *bdma_chan, int bd_num)
 				priv->msix[idx].irq_name, (void *)bdma_chan);
 
 		if (rc)	{
-			tsi_debug(DMA, &bdma_chan->dchan.dev->device,
+			tsi_debug(DMA, dmaengine_chan_dev(&bdma_chan->dchan),
 				  "Unable to get MSI-X for DMAC%d-INT",
 				  bdma_chan->id);
 			free_irq(
@@ -305,20 +305,20 @@ static irqreturn_t tsi721_bdma_msix(int irq, void *ptr)
 static void tsi721_start_dma(struct tsi721_bdma_chan *bdma_chan)
 {
 	if (!tsi721_dma_is_idle(bdma_chan)) {
-		tsi_err(&bdma_chan->dchan.dev->device,
+		tsi_err(dmaengine_chan_dev(&bdma_chan->dchan),
 			"DMAC%d Attempt to start non-idle channel",
 			bdma_chan->id);
 		return;
 	}
 
 	if (bdma_chan->wr_count == bdma_chan->wr_count_next) {
-		tsi_err(&bdma_chan->dchan.dev->device,
+		tsi_err(dmaengine_chan_dev(&bdma_chan->dchan),
 			"DMAC%d Attempt to start DMA with no BDs ready %d",
 			bdma_chan->id, task_pid_nr(current));
 		return;
 	}
 
-	tsi_debug(DMA, &bdma_chan->dchan.dev->device, "DMAC%d (wrc=%d) %d",
+	tsi_debug(DMA, dmaengine_chan_dev(&bdma_chan->dchan), "DMAC%d (wrc=%d) %d",
 		  bdma_chan->id, bdma_chan->wr_count_next,
 		  task_pid_nr(current));
 
@@ -422,7 +422,7 @@ static int tsi721_submit_sg(struct tsi721_tx_desc *desc)
 	struct tsi721_dma_desc *bd_ptr = NULL;
 	u32 idx, rd_idx;
 	u32 add_count = 0;
-	struct device *ch_dev = &dchan->dev->device;
+	struct device *ch_dev = dmaengine_chan_dev(dchan);
 
 	if (!tsi721_dma_is_idle(bdma_chan)) {
 		tsi_err(ch_dev, "DMAC%d ERR: Attempt to use non-idle channel",
@@ -536,7 +536,7 @@ static void tsi721_advance_work(struct tsi721_bdma_chan *bdma_chan,
 {
 	int err;
 
-	tsi_debug(DMA, &bdma_chan->dchan.dev->device, "DMAC%d", bdma_chan->id);
+	tsi_debug(DMA, dmaengine_chan_dev(&bdma_chan->dchan), "DMAC%d", bdma_chan->id);
 
 	if (!tsi721_dma_is_idle(bdma_chan))
 		return;
@@ -558,13 +558,13 @@ static void tsi721_advance_work(struct tsi721_bdma_chan *bdma_chan,
 			tsi721_start_dma(bdma_chan);
 		else {
 			tsi721_dma_tx_err(bdma_chan, desc);
-			tsi_debug(DMA, &bdma_chan->dchan.dev->device,
-				"DMAC%d ERR: tsi721_submit_sg failed with err=%d",
-				bdma_chan->id, err);
+			tsi_debug(DMA, dmaengine_chan_dev(&bdma_chan->dchan),
+				  "DMAC%d ERR: tsi721_submit_sg failed with err=%d",
+				  bdma_chan->id, err);
 		}
 	}
 
-	tsi_debug(DMA, &bdma_chan->dchan.dev->device, "DMAC%d Exit",
+	tsi_debug(DMA, dmaengine_chan_dev(&bdma_chan->dchan), "DMAC%d Exit",
 		  bdma_chan->id);
 }
 
@@ -574,7 +574,7 @@ static void tsi721_dma_tasklet(unsigned long data)
 	u32 dmac_int, dmac_sts;
 
 	dmac_int = ioread32(bdma_chan->regs + TSI721_DMAC_INT);
-	tsi_debug(DMA, &bdma_chan->dchan.dev->device, "DMAC%d_INT = 0x%x",
+	tsi_debug(DMA, dmaengine_chan_dev(&bdma_chan->dchan), "DMAC%d_INT = 0x%x",
 		  bdma_chan->id, dmac_int);
 	/* Clear channel interrupts */
 	iowrite32(dmac_int, bdma_chan->regs + TSI721_DMAC_INT);
@@ -585,7 +585,7 @@ static void tsi721_dma_tasklet(unsigned long data)
 
 		desc = bdma_chan->active_tx;
 		dmac_sts = ioread32(bdma_chan->regs + TSI721_DMAC_STS);
-		tsi_err(&bdma_chan->dchan.dev->device,
+		tsi_err(dmaengine_chan_dev(&bdma_chan->dchan),
 			"DMAC%d_STS = 0x%x did=%d raddr=0x%llx",
 			bdma_chan->id, dmac_sts, desc->destid, desc->rio_addr);
 
@@ -608,7 +608,7 @@ static void tsi721_dma_tasklet(unsigned long data)
 		} while ((dmac_sts & TSI721_DMAC_STS_ABORT) && i);
 
 		if (dmac_sts & TSI721_DMAC_STS_ABORT) {
-			tsi_err(&bdma_chan->dchan.dev->device,
+			tsi_err(dmaengine_chan_dev(&bdma_chan->dchan),
 				"Failed to re-initiate DMAC%d",	bdma_chan->id);
 			spin_unlock(&bdma_chan->lock);
 			goto err_out;
@@ -649,7 +649,7 @@ static void tsi721_dma_tasklet(unsigned long data)
 	}
 
 	if (dmac_int & TSI721_DMAC_INT_STFULL) {
-		tsi_err(&bdma_chan->dchan.dev->device,
+		tsi_err(dmaengine_chan_dev(&bdma_chan->dchan),
 			"DMAC%d descriptor status FIFO is full",
 			bdma_chan->id);
 	}
@@ -698,7 +698,7 @@ static dma_cookie_t tsi721_tx_submit(struct dma_async_tx_descriptor *txd)
 
 	/* Check if the descriptor is detached from any lists */
 	if (!list_empty(&desc->desc_node)) {
-		tsi_err(&bdma_chan->dchan.dev->device,
+		tsi_err(dmaengine_chan_dev(&bdma_chan->dchan),
 			"DMAC%d wrong state of descriptor %p",
 			bdma_chan->id, txd);
 		return -EIO;
@@ -726,14 +726,14 @@ static int tsi721_alloc_chan_resources(struct dma_chan *dchan)
 	struct tsi721_tx_desc *desc;
 	int i;
 
-	tsi_debug(DMA, &dchan->dev->device, "DMAC%d", bdma_chan->id);
+	tsi_debug(DMA, dmaengine_chan_dev(dchan), "DMAC%d", bdma_chan->id);
 
 	if (bdma_chan->bd_base)
 		return dma_txqueue_sz;
 
 	/* Initialize BDMA channel */
 	if (tsi721_bdma_ch_init(bdma_chan, dma_desc_per_channel)) {
-		tsi_err(&dchan->dev->device, "Unable to initialize DMAC%d",
+		tsi_err(dmaengine_chan_dev(dchan), "Unable to initialize DMAC%d",
 			bdma_chan->id);
 		return -ENODEV;
 	}
@@ -781,7 +781,7 @@ static void tsi721_free_chan_resources(struct dma_chan *dchan)
 {
 	struct tsi721_bdma_chan *bdma_chan = to_tsi721_chan(dchan);
 
-	tsi_debug(DMA, &dchan->dev->device, "DMAC%d", bdma_chan->id);
+	tsi_debug(DMA, dmaengine_chan_dev(dchan), "DMAC%d", bdma_chan->id);
 
 	if (!bdma_chan->bd_base)
 		return;
@@ -812,7 +812,7 @@ static void tsi721_issue_pending(struct dma_chan *dchan)
 {
 	struct tsi721_bdma_chan *bdma_chan = to_tsi721_chan(dchan);
 
-	tsi_debug(DMA, &dchan->dev->device, "DMAC%d", bdma_chan->id);
+	tsi_debug(DMA, dmaengine_chan_dev(dchan), "DMAC%d", bdma_chan->id);
 
 	spin_lock_bh(&bdma_chan->lock);
 	if (tsi721_dma_is_idle(bdma_chan) && bdma_chan->active) {
@@ -834,12 +834,12 @@ struct dma_async_tx_descriptor *tsi721_prep_rio_sg(struct dma_chan *dchan,
 	struct dma_async_tx_descriptor *txd = NULL;
 
 	if (!sgl || !sg_len) {
-		tsi_err(&dchan->dev->device, "DMAC%d No SG list",
+		tsi_err(dmaengine_chan_dev(dchan), "DMAC%d No SG list",
 			bdma_chan->id);
 		return ERR_PTR(-EINVAL);
 	}
 
-	tsi_debug(DMA, &dchan->dev->device, "DMAC%d %s", bdma_chan->id,
+	tsi_debug(DMA, dmaengine_chan_dev(dchan), "DMAC%d %s", bdma_chan->id,
 		  (dir == DMA_DEV_TO_MEM)?"READ":"WRITE");
 
 	if (dir == DMA_DEV_TO_MEM)
@@ -858,7 +858,7 @@ struct dma_async_tx_descriptor *tsi721_prep_rio_sg(struct dma_chan *dchan,
 			break;
 		}
 	} else {
-		tsi_err(&dchan->dev->device,
+		tsi_err(dmaengine_chan_dev(dchan),
 			"DMAC%d Unsupported DMA direction option",
 			bdma_chan->id);
 		return ERR_PTR(-EINVAL);
@@ -883,7 +883,7 @@ struct dma_async_tx_descriptor *tsi721_prep_rio_sg(struct dma_chan *dchan,
 	spin_unlock_bh(&bdma_chan->lock);
 
 	if (!txd) {
-		tsi_debug(DMA, &dchan->dev->device,
+		tsi_debug(DMA, dmaengine_chan_dev(dchan),
 			  "DMAC%d free TXD is not available", bdma_chan->id);
 		return ERR_PTR(-EBUSY);
 	}
@@ -897,7 +897,7 @@ static int tsi721_terminate_all(struct dma_chan *dchan)
 	struct tsi721_tx_desc *desc, *_d;
 	LIST_HEAD(list);
 
-	tsi_debug(DMA, &dchan->dev->device, "DMAC%d", bdma_chan->id);
+	tsi_debug(DMA, dmaengine_chan_dev(dchan), "DMAC%d", bdma_chan->id);
 
 	spin_lock_bh(&bdma_chan->lock);
 

-- 
2.43.0

