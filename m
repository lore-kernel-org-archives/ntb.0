Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797538616;
	b=IknRb66ptv+MfGvipx7aMjvh3RHAuZETJV7gYwD+rVgycEP4fGmZnEBha+kAfziYpAPI
	 J7RXHdBrPE88mOurHX/fojeUAjni9ABppP1cat9SBw4auZRSLndEivzLIRWWNXBC1Ptjo
	 QGqKpmzOpISBdhPaDyjcjc1T+4nlEz3UMebSBGKDI1AT0zFfgQ9SYEPrtcxgEy+lbbpWx
	 Dm0bnusmhaSE6HbJdh8W6ABMyQfWcMpUDBEpY7HynFRjleLoFo0MzSnJvV0363reqcKSj
	 aM8jkLLOPPovaVC8sdq5j7/WMQtdkUM+AwXiT8B5QOo/DWTGU8fp1EdyPYed4Ssswdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538616;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=MlOUSIZbVqTIkPEN5fISeLeE8v7zWtelyVZp0odsDgk=;
	b=k9sEk8e7S8pzZtpiJgzMATF1fn0QOkLIJvNVSu20hWEBsj8HxZuSrF7disrXSssk+2gm
	 HibRkuvPYObwHbr7wPg0Nuuw7xfMtvYTa5ndYY/kuPHtl1VpXIL6ZdgI8q+YkluQp7tc8
	 zZTMpJwjlCPgxAPWzMGUp+Thxo1ZZ0hJczI5J+cAOL3CLMLG3BJQ8pnsfTqcrSLuA+8xX
	 tUD9694gHOTsPN6iqx1+d0+QAMmDBg2gufPsj8JzbHC+KnIx0TidjqfVuWAgFuZPndN8h
	 DzG+ta9B89H02meSrcMgHFa5VttpSzJeyhXGb0Tnp4/BGEbQYPnVDYgSwxsv5KOjkeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=IFhXzXwS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.39
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013039.outbound.protection.outlook.com [40.107.162.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446E5606A323;
	Thu, 17 Dec 2026 20:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 446E5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=IFhXzXwS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jmB/xf1+pzEGYnr5CYU3iPiIcamJG1LRskks2fuDF0ysr45R5WSPx1kvTfT5WGWy4paGosH6RyDnYVe+cwyso5Lq0s7HgUUyVvF0+P8Hsgs5VCPM6nX2/QfPEb+TV+AcRYGs3/MJrcBEXzVDloOjhBTXq7qChJmMCoexF1nybjy8dcfA7FqcDSf9RnQuoRgmibCc9dVCr68FwJpAMWVR+SuAm6JGhljiYdNIm+/f8wYP+Qkswhdjnklq1hgpk31XyC3+BCN46vlMUISutBNdItzu1VZ4RVAvQ5A3oqDXXO4sqvWYvVH+n2Eq4eFNlH4YXsLC3EYedH93vZ/GrLvlLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MlOUSIZbVqTIkPEN5fISeLeE8v7zWtelyVZp0odsDgk=;
 b=q5O6+QgF9P2QwJyu2KqEJmgC34pS8ivAgKxGw6eztoNdZVhphwilMi5hx9ocFFpS7DjnD11p/dQA1QfVdrDH5WcG2i0SUcRjrqV+9DbO+8faYQ5e6S43POntVdGv0cDXz5zrUl+lwNORJyJP2rXCFZFjtrCrKeCdxEwQtf8I6UZW7YVlg8BiNEkVpcrdv1xQo/xUEsauxOcrrox07WlAB3zwZg+ip06k7Ulvu9L899/yVjg6IGU2GRVAMi7EIMt35jGxu8nnId44uXCC0f8hULabq0nND4smKoX7zwgMqFsi6oRul3UXnGrPD5nLC3rfOKML/sjzJEdcOPNwBquYxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MlOUSIZbVqTIkPEN5fISeLeE8v7zWtelyVZp0odsDgk=;
 b=IFhXzXwSu/iZVoD3FkVSFLP011Mc8DkEA9kIg8KswKfwHGRfPo5kke0BeEkOZQYfU68C/CnU7lfMampHFnvts+NE1ntZEyl9gB8aRuGMZ0DJ7iHXgnssPV/va2f2T0a5i9La/cB3XCJJWjYqLA/YrC26zsMIfXxwXKVVq4a2v4JT5IOrvNxLMjVOrOcqv5U8KZLZzpQfZtC/bXJ+t7xhevolSWSuwPM2bi0XmpAsCIxgP4sCGnReP+YcooOrrjgFOMkerD0NvidVjdZ7WVK89JivWaGp4o1Ko0Vw5ihR0Aoor3Vj52Cn1vnYDHO9huQChiP4HzqljhZ7F33tgBtB9g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV4PR04MB11796.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 20:16:49 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 20:16:49 +0000
From: Frank.Li@oss.nxp.com
Subject: [PATCH 0/3] dmaegnine: cleanup dma_chan::dev
Date: Thu, 17 Dec 2026 15:16:40 -0500
Message-Id: <20261217-clean_dma_chan_dev-v1-0-9c8c428984a8@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAClDJGsC/yXM2woCIRSF4VeRfT2CGjjSq0SIh13tKBt0kkB89
 7QuPxbrb1AwExY4sgYZKxV6pQG5MAg3l67IKQ6DEkpLJVceHuiSjU9n524jVm6kEdqv3hy8gnH
 cMl7o84uezn+Xt79j2GcJev8CZd46g3YAAAA=
X-Change-ID: 20261217-clean_dma_chan_dev-81806b7b83b2
To: Matt Porter <mporter@kernel.crashing.org>, 
 Alexandre Bounine <alex.bou9@gmail.com>, Jon Mason <jdmason@kudzu.us>, 
 Dave Jiang <dave.jiang@intel.com>, Allen Hubbe <allenbh@gmail.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: linux-kernel@vger.kernel.org, ntb@lists.linux.dev, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797538604; l=985;
 i=Frank.Li@nxp.com; s=20240130; h=from:subject:message-id;
 bh=188tglXw+qD00uMA70O7ZESclTprju+sIv2fOO+G6qY=;
 b=emG9+0ywee0VgLOtA0MtIcBTroEfdoZn+hZI7pdoT8EeN8735PTCVFa8gmYIMwV0P7wxAUGDO
 hJS2Oy1ejAqANT4ZMkm6TgT3MB1aHjGhPFzC6txoicz0lDiwqky/8Xy
X-Developer-Key: i=Frank.Li@nxp.com; a=ed25519;
 pk=I0L1sDUfPxpAkRvPKy7MdauTuSENRq+DnA+G4qcS94Q=
X-ClientProxiedBy: PH8PR15CA0003.namprd15.prod.outlook.com
 (2603:10b6:510:2d2::25) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV4PR04MB11796:EE_
X-MS-PublicTrafficType: Email
client-request-id: 849ed399-9f25-45c5-a56c-fa861224655c
request-id: 9262cc54-a78c-4706-8f8e-08df5c7aaeb1
X-MS-Office365-Filtering-Correlation-Id: 9262cc54-a78c-4706-8f8e-08df5c7aaeb1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|376014|366016|19092799006|1800799024|18002099003|10067099003|261026130827099003|261028144727099003|261022113327099003|261021130227099003|261102123227099003|261009221227099003|261021135927099003|261021121427099003|261009223027099003|261026140227099003|261022105027099003|261026121527099003|261022115727099003|261022075727099003|261021123027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	NXneVeXoR1TQeGPsOyDvYYcL8Xjdc+v48CWtnDr3Cj+Xkip73gpyd0DpNS1cWoBd77JwHdC0D5+z3ihdaCkoFTv3NJ7FrZasp84A9OZmnyp2/Ys0iN2NZdlfmnKnSxfSbV6XZu7Mlz2uBXeWoC5oe+vVTgDedZSc9KFdkGo++tL5R1dsi+ZJhFShjsvodmE20gQOUlnY66fRdqb0dYGEOwYtP/xQLwaGEHEXGZOLxMykYnlamYqxs8xYI8GBB2aAKReNgEgF6jFWJGXj93nhKjDL2F4946TP5uORPNt/1RM+QfA3rwZFjKsL038JROeVa3mwZvkt/uQtrTfn0WsWNS9HSqj0ISWRegRk/i/tcyriLNZAOgprSv1AMa2fi10bLR6sJhNI29dDZ+57XhXdJG3dBbNw2dPYhhhYpx7aZtyB+o9lDx4s+yjPsG7/32okPaSE6GuFTH2Q79YIMOn9Atb5FbAVXViwJYzUPSMlWYl/R4tp0ZUNmonJTrE7Zh4ingPmILYiMLFgwNe3A/XGg0dQhD1BaNBGt9RUirUMWlnjvUfsYMSaTpypFPQ4VAcS+qYKkt8UdyAqXHdhtgdF6T3aAv3GC2HFPy4qjZiVbi2orgA5xZeLjFH9p8O8Hcemk2udBJC1shxqg7SEivJapnbXdopvlwtGGuoKRtBcxMo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(366016)(19092799006)(1800799024)(18002099003)(10067099003)(261026130827099003)(261028144727099003)(261022113327099003)(261021130227099003)(261102123227099003)(261009221227099003)(261021135927099003)(261021121427099003)(261009223027099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022115727099003)(261022075727099003)(261021123027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OXgxVXpIK0xiZHF5elRkZkVaMmNURTkxRERMaTFsZXMvbWxpMDlOckxuMFZN?=
 =?utf-8?B?VXRYK0Q3dUZLSVl3OGk4NFBDRVZ0M0VTYVEvVFVvRkxLQ0drV2JHZWpHbXBK?=
 =?utf-8?B?emJaTEw2dysyT0Z2MEFCOWowMFd2MVpCM2oweDdmcVYrSk94a3VMZ3owUEhH?=
 =?utf-8?B?d3ZBUVloc3V1d2EzclRFT0wvL21xM3ZXK2trNG9qZVlHL0llTk1vaWVlYmpG?=
 =?utf-8?B?MGlweXZabk84NnRYYWU1SUtKc3MxUWt5Tml1MlpxbzZXdSs0YzdKaGkwdzFp?=
 =?utf-8?B?MWs0WERZOFVTSmhIYjZlVHFVUTBWd1ovS0JSaS9pbkRvSmQ2WExOUThhemRN?=
 =?utf-8?B?L2FuSzhZTkxTSlRSS2dKT0JKQ3BLRy96dEo2S3kyMW43NEdiSEdvczNHN1FL?=
 =?utf-8?B?VGQwa2JZbVFJNHlYWjZyeGluRUk1V21UTDNQSnhFWStYejlkR2szNERNR0Mv?=
 =?utf-8?B?ajYyVk1YWDF3QXB6ODZCM0drazBkMElzYTF6UVpnS2xsMEFxVUI3MDB0Z1pa?=
 =?utf-8?B?Mmlnc2NRY0VIbFUzRVYyMzd5Z013WmhVWkpJK0VCd2dkcWQrODk3K1pYSXZK?=
 =?utf-8?B?L2l5NUV2OWpRS0R5Mm5uV0NnMWJPSzJqSEhqV25NK0lnYmhZYUt1UUxDR0V6?=
 =?utf-8?B?NTYyNjhScHlEMDl3Qjh2aEhZcGMzQ1QyWTRwSjBDRUtoa0VVUmdsQ0UweDV1?=
 =?utf-8?B?R21yWjlSaGJ5bEVDdmo4L0JERnVYclpUcnVHZmM2MGkvYXdHTHRKZjRwTVNM?=
 =?utf-8?B?YVhvWElCRk5Pc1V6WGZaR0FxWTY2ZU8wMGppdWVmcXZIUEwxUEFKU3pDQ0Zt?=
 =?utf-8?B?TGVJdmJmQmllRkQ2aTVIdWJNSXVIQkZJYmptUzI0NTdiSXhvQi9RemJlZitC?=
 =?utf-8?B?ZnVyellwOERLcisxcUJXTE9Md29vS0VKLyt6R01lbzZDVjRUZ25iSmdKZ2lE?=
 =?utf-8?B?SDV2UXN2U2JkSWtLbnJNaVJLdyswTDZEclBvUzJ0TzJYeENrcVdPckR5S21o?=
 =?utf-8?B?VG1jUytIdHFIbXo4MUxvQURIWE9acUdFbnB2dmpJdmowckNXWEgxZ094c3M5?=
 =?utf-8?B?dHlOcGdPZ3R4a2R6bHBCOVc4ZEcvenhSSUZuOGhyUnJNMGwvSzhtUGdBMERP?=
 =?utf-8?B?Qi9qNnc3WGN5akpDNnpOOVBadEh2TDJoa1c3dXhXenk1QnlhVWVaZVF1MG9Y?=
 =?utf-8?B?OWxCU0lKUkpIWTM5R29hRy9GeDgzamx1aU1UeG8rKzNCa1krQlJiYTdtTlg4?=
 =?utf-8?B?eFBUUHhoR080ZWdPTDYxdXBpUWZlSiszemx4Um1IK3k1S1pGbUQyckxPZ2tz?=
 =?utf-8?B?anliMGZ1dnJsc01TeWZtZHBFYlBmbWxUaWVZMU41dlZKYWZOTktkampPTVFC?=
 =?utf-8?B?UmJFeEZ0Ujd5M0VzYS9GWHBsdDhTeEdYUXd0TkRLVExDdXBrdTRhYXBpSncx?=
 =?utf-8?B?TUtDc0NlMmJBOTlRbzNuZHFETWc3ekw1clhMb2lGV1EzWjdVQUhpeDFwTkRC?=
 =?utf-8?B?YkpyakNVUWNaeUtDa1QybVp4YkhXT0cwQUluSERVT0NFT3hvcStjOEtRaTdY?=
 =?utf-8?B?UktLS2lLRTdFL2JXWWZZZTlQaENaVVZwdkczaXJRY3JkN05QVXF5MkR4UDcy?=
 =?utf-8?B?cnhsd0dCNHFLL1hVUmJyRFdHNDl6TjhjbmlvMWhNODU3M0FQTWd6WXNVTGZV?=
 =?utf-8?B?OHRkNmRrV09RbFAvaGN4bmxrTmR0UWJ3dlNhWG02eEdJY3pNZFFjaFJwam9z?=
 =?utf-8?B?L0YyWVBZc3FIVE1TM3RKWlBqMDdkTWhPWGdLYUtreExWRjJHM1dVUjArRUk5?=
 =?utf-8?B?Z0I4cnFML2JlbzByL1lUWHFHR0xsSkVzVnlYSnU4WWtyWjBvTHRyWk10V0h6?=
 =?utf-8?B?c3p1Z1gyWW94aUVia3g4eURtQ1hDMkJ0amxiZGY0SW1YSE5pcitxUnA4U2U1?=
 =?utf-8?B?WjV1TUk2TTlzei84YU1IWU5CaTJ2N0hHSkVuMGZ3V0dnV2JVMnNycmdBWE4y?=
 =?utf-8?B?NjJvaDg4SzU2ZHJMSnMzK3Exd3czOGFBOUxpYUZLaDE2R1RXQ0h5VDZqcHdV?=
 =?utf-8?B?WUZycERXT0l0Y2dHRFBVbTMweGRKenpsMlNYTHkyNGFRd3R0N2NTYWlvVHdo?=
 =?utf-8?B?SFR2REw0VmlZQ0RZekYzT0wxRFhvSGVXaHIySVoyWVRjcC9vdXZsWXJYL3VO?=
 =?utf-8?B?eWdLLy9vZ0piaEZvRzN2UzZKMU85U3lqT0tXR0VST3QvZERTN2x1ZHFTSnpn?=
 =?utf-8?B?dkFCbWYwc1c1TmlFR1A0eXBLTzZ1WmhSNjAzWi9XQlBPdEtDZHh3ek0ybG1w?=
 =?utf-8?B?SEcycDIyT0o5SXRVbnJib3YvSC9OalFQVkgwWFRoWTRZRVJEWWxkTy8wVDMw?=
 =?utf-8?Q?uMKE8uXEpnZyL/ZI=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9262cc54-a78c-4706-8f8e-08df5c7aaeb1
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:16:49.7487
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SviGMLIwt1gDUkraqSF9TGRlq7MoXl2XZ8emer7679lBjDVGrkG+KqZY4CL0ApK7GYssGePYNDRrKIErKZZHSXukc6G46pTScf+iStPEnucEAIx+T4N78RAagN31VMyC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB11796

Since commit 6ad1b49cc30d ("dmaengine: add union chan_dev for
dma_chan::dev for clarity"), 'dev' is being renamed to 'chan_dev', but
code outside drivers/dma still uses 'dev'.

Cleanup last dma_chan::dev users, which out of dmaengine tree.

then remove dma_chan::dev. Pass allyesconfig

Signed-off-by: Frank Li <Frank.Li@nxp.com>
---
Frank Li (3):
      rapidio: use dmaengine_chan_dev() and dma_chan_name() APIs
      NTB: ntb_transport: use dmaengine_chan_dev() API
      dmaengine: remove struct dma_chan::dev

 drivers/ntb/ntb_transport.c              |  2 +-
 drivers/rapidio/devices/rio_mport_cdev.c |  2 +-
 drivers/rapidio/devices/tsi721_dma.c     | 60 ++++++++++++++++----------------
 include/linux/dmaengine.h                | 10 ++----
 4 files changed, 34 insertions(+), 40 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261217-clean_dma_chan_dev-81806b7b83b2

Best regards,
--  
Frank Li <Frank.Li@nxp.com>

