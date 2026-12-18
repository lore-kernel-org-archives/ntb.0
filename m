Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609531;
	b=kJ1u7IGZL9p1YuvHi+zc+E7wFESNRLOJEPNSrdgukfXt6nxZMPxpI6zIkbk13/T5c5TL
	 0Wom9mpRhEjxsd92sjI4H6CEmSuxxWz/hMDcFeKUr2VIJsxbGq7IX9+NmoKmcOPRJ9+RT
	 xyXTZeC3FDNrSkoYyg9WIalK1ReTLFZ5/qZr6DBQ2a8pnrYYUnNcloiN8YFruyA5AWE3l
	 KclWTo/Hf1biqE3o441xJpsHLU2iATHXn1Ec7ulUx+LvQ0M9F9JLTy7S6W+hcbnqTGbL4
	 +LjuWZ1CnugGv1ZON8BNNAelUABnfuPvRittfii2jMz14FqJpyLefQ+S/8kXIkfRgWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609531;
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
	bh=dJ1Pl4HNwwHPDkG+25G3KsjPr8hBdPyxURJAYSDP4HY=;
	b=YvgxTCNvJ/U5AqAtRON0B2q4K3nOL4GJzik4w1hXLFtXNiAq2zUVUjezqEfwI2AMxxBh
	 q2c6K19WMj1G0RojhwuBweUobSudX4wbJMOL+P4V/euee77lecVPq+Mw8okRAyc4dCwvc
	 QZZYcx92JL4Y7/sznQdtncKGfrxtCiYm7HYtYTrTHBDp/N2CJdXBTiI1LygbNCJYEeWta
	 GQThuJ3+wjudFYwFvtPtn2yHoC5/IX6qTn+FCDXD2k2VoN8wDi/jgbLgb4qfeBaka/jIv
	 y/anFJDoFPlFitAwptn/fVKp2xqSrVlOdF7xbKmhfFBekToWvR3ZMGOAWPyOo7PscTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=i1yg1iDR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.27
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013027.outbound.protection.outlook.com [40.107.162.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4290606A68D;
	Fri, 18 Dec 2026 15:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4290606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=i1yg1iDR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RvfLRhZu/uWC6gFS2rll0aPzLqs9QTze5rbeSr/nTw9SF1HbLHqPlo6FkCwtFqq4UplA70sRf5H860rIVpYUB7NxIvihyBD5xcsTC146sKqBbBZi5KN/opVk2VTuWASVJBsbR0JVdlmbeXSNq+76+qbTfNc8Qhw3Uh7Bcs9IsRLmfTvOxLQcOhXoiqdbzDfWj4PpEUo76RklIEtukFv6Yc8q8V7+d7kyLWB5qDNyY+cBVOaewcK6wmPhSk4S3RlrCHruV2WNysh/YaolULJT7FrnvnZdyCmAVWd55gUd5CpdGGHxV9SND8XqBlib8+bQiPb5OwGQdd77nNT5/CXPYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dJ1Pl4HNwwHPDkG+25G3KsjPr8hBdPyxURJAYSDP4HY=;
 b=sKCfsC8Xo8ebrXyreOzfsLi6psKXTL0JpCg2jL3L+e7Suzwh+gXQast/IJJU2pFCAmuRquLsPD3KNgRHLmiy8e56sfQZ4FH4UHC75GS7Tz/KSsSMKi3q0BEQ2g7s27ypUPm3eE+ncaEuJnJHYqRsw41PHQaMPH2qytNEDtOKEq0gx4GWSO2mbd1CGUZ7eKMv2OmZKx4gqizLPZ5WK/uusCly4RHqfZf2tA5K0x/Ei2uAG0f0AfzC+mdJhr8uErNuhS/mDBQxQejCYHjIvHOphTrsVtG35I9lW6OSfcC1wTnm+HKSIIuKG3380GrB8woqksBiN4USsQCqjOA6fawjoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dJ1Pl4HNwwHPDkG+25G3KsjPr8hBdPyxURJAYSDP4HY=;
 b=i1yg1iDR0o03VmeaPxN9IsHQwuTppVFVgt1jMam+FH0qFurIPj92h7W0+ICo4K9Gqf/Gb06U5IsVIxdJC/W4l5ZFOJkj48BTPZc07Tec26tCh94t8YGjpUDxSxPIH+kvG88gNM+T1Rk+JzmKj0KfLBTB0GWPneWImSOwpXAdk+iLXqCXI6fC1VeeL1ZYAOUrORsGO3Ss9tAzbt85GOJbwSP45Qod7NXkTIsPS51QWJtlQ4qKp/S/Mx9XsoxBhjK9J/dNPcUY1gl7Uh2497U3Af6e7IXslhMoh80b1K3+9PiM/n/yWpGtAhe+ocF/+6tC+m0AT1rn5/fyqpwd3DpWQg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV2PR04MB12293.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 15:58:46 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 15:58:46 +0000
From: Frank.Li@oss.nxp.com
Date: Fri, 18 Dec 2026 10:58:22 -0500
Subject: [PATCH v2 3/4] dmaengine: ioat: use dmaengine_chan_dev() APIs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-clean_dma_chan_dev-v2-3-a34e6cb3656e@nxp.com>
References: <20261218-clean_dma_chan_dev-v2-0-a34e6cb3656e@nxp.com>
In-Reply-To: <20261218-clean_dma_chan_dev-v2-0-a34e6cb3656e@nxp.com>
To: Matt Porter <mporter@kernel.crashing.org>, 
 Alexandre Bounine <alex.bou9@gmail.com>, Jon Mason <jdmason@kudzu.us>, 
 Dave Jiang <dave.jiang@intel.com>, Allen Hubbe <allenbh@gmail.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: linux-kernel@vger.kernel.org, ntb@lists.linux.dev, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797609505; l=973;
 i=Frank.Li@nxp.com; s=20240130; h=from:subject:message-id;
 bh=3L+kP8wPqQ4Aqcna2DAsi782UA7k44ba9aj56i+QR1c=;
 b=Gcyp9pBzbwr9KBPUeMox9pnlqHg0aX7j+SalOqlYYrz9fS0cop6Rj3EHnvpkXJWzzSIb7m3rQ
 mlxzAQ46S2RDXq9CZ6n1DhfV9fdDkdHFLuwqnYj3hsORDuNyJGIEo61
X-Developer-Key: i=Frank.Li@nxp.com; a=ed25519;
 pk=I0L1sDUfPxpAkRvPKy7MdauTuSENRq+DnA+G4qcS94Q=
X-ClientProxiedBy: PH8PR02CA0001.namprd02.prod.outlook.com
 (2603:10b6:510:2d0::19) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV2PR04MB12293:EE_
X-MS-PublicTrafficType: Email
client-request-id: f1d546fd-6492-419f-91b9-8d71275f708e
request-id: a48a425f-c498-4a03-c896-08df5d1fcc6d
X-MS-Office365-Filtering-Correlation-Id: a48a425f-c498-4a03-c896-08df5d1fcc6d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|23010399003|376014|19092799006|366016|22082099003|18002099003|10067099003|261102123227099003|261021123027099003|261021121427099003|11063799006|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	KDcRjed/A1EUIBG8ng0/nUbAdmL/5PJXPK/d6EXR5Du36boAJbfXrBIMWt1pQ5TyyxD7P0lXNhTgTsbSj9Kp0acZdY+U+waWMnypPSVrSlj6DdlQtcEtk98a9FZZYsEB4MVrLbne9tENmc7CAMYSStNrqeXAToS1l6QRA4+Dao+Ke5iheOcK6mRImd+V6wWqG/tYweCwGb1qRgz0xQoGIUPQrizH1vddOe7aNLqUWFcjNYlXj03KCasu0p6TPXH/mT43A423N8YlgsuChoutY8HmK/FKWeCvmZy9ry/td+50mICbJsFGirp7VbH/Z4slKLhkTVghvHu5RlCglbXEGnKwp/13XpGcs+vzYbCWIc9KoldKBJvDppPjPT2SQj/wwTpI5t/j9xjjEoWw5dmRlBdbrG0CD9i+Y1Cw8SAxggaXxEnC+4V1DvNxoBVor5dIx0hWubby5Cuc6sZeExp3FRbGLaeQ6h1Q1qbrUJThQJQpEH9ceDfJIUh2+/5LqBqPm/0/U/8Txk1Zh3wmQ53CDLY6lfBsAiKaD+PSyFJKERnpFkG1zCjEkr147Hd/Hrix85y5IItXiCVooDXRCEkRquIj/yGZQXQltVK56/evYzX6UfbMNwnVrnOMAQwRxa1yhqmJNJIt1poCC06Gwe7AoWFBsHd2JA6aih6m9KGU2d0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(23010399003)(376014)(19092799006)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(11063799006)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dHlSTDNXc1BiVFZtQ1AyVFR5alJMSmxVZjdudkNyaks5Q3JwMWp3STBBTGlw?=
 =?utf-8?B?UHk5UDFZMHdoOWlaa0kwcERUMk9GdWpDR1pYeDBaY0d5NG9tRSthVUlnTkJQ?=
 =?utf-8?B?dHlzNk1QZ3h4UGRuYXJaMHZsZU5EcXZ0RkhCT0wyWG9CQ3dzd001NUhFeEhC?=
 =?utf-8?B?WEpXdlkrNnUvU3JDQTR6TGY5OVZYRWFkQnBKa0R6a1J3bk53MERmbTIrK1Nr?=
 =?utf-8?B?UFJFK1lmaHpaWlA3d0k0QUxiWkswSmhLK01wWmxlY3I1M3labHpwZ3p4bitt?=
 =?utf-8?B?bW9zaFQ5Zm9QUUpCdmM2ODdXUXoxZERSQ1dlMnJVOURoS09XNXg3cEZwQzVJ?=
 =?utf-8?B?aDhRNDFwT3Mwc2ZFU2tkV3ZUQXRzQStIU1JVVXpGUUZaV2t5OGV1OTVJa091?=
 =?utf-8?B?aFJrNHVPU3YwLzlXaEJEdDJGVnk5b2ROeWU5dE9ybjRNSnhvTEc3SHFDL0Z4?=
 =?utf-8?B?K3VBb3lZeVFzR2szQ1BkaWlKVFJ5OVdaTUYrTDAvaU9YbkVXUmVnL25GTmY4?=
 =?utf-8?B?VG9LWGxuQjBkS0J2SkwzM29NOHcySFZJek9sckU1aWtsQ2tSU1pLV1plQUxu?=
 =?utf-8?B?YVIwejNEamJRR2V1anRLV3c0UGR3Q3JpSE13QWVmNklhT3k1U2hIWVJSZFVs?=
 =?utf-8?B?ak14SzIwS1o0OVU5Y0FjekEySExDcXpMV0FZTkRZVWg0RlFpdTl3c2wrM2tn?=
 =?utf-8?B?NjVGL3B4VnV0ZGtLSGUzdXlYT3dRODNta25kcFcxQ2kvdnFoNTZRZXNSU2w2?=
 =?utf-8?B?a2cxamdXK2czSEZYajRHNzRVeXF0ejlCQVhPTHl6UG5oMzV5N0RYMDZjcVRU?=
 =?utf-8?B?RUkrcVU3RDZkZWMxQ1BqUVVYQWxUWGtnb3VrREVGL2JlWkZsTUVENzZGRXdk?=
 =?utf-8?B?alRscTJOR2ZCTXJqaUF5RDRlcHg0aGZNN3p5dkluRStRdFR2ZDNBQzdqdlRT?=
 =?utf-8?B?dHAyS05nb1lrQ0JkZlgwRXBMTXk5NTg5UktaSkhDRFRVclFLZTJCWGJoRmdM?=
 =?utf-8?B?ajZOa3V3b3lvVVhaUDc4cnplcmJCblJaZC9YTFVQdG5vREIvUHljSnJpOXlL?=
 =?utf-8?B?R1BrRWtEV2duNzMyc1MxcVB1V2ExdmR1aURhSWMrT0xickdXVjBBcW1LdWpK?=
 =?utf-8?B?UGRLR1dta25SV05FdGFDeElVMS9HSzU0TnMzSjZxOXB1cGREdjNtSE5scU9J?=
 =?utf-8?B?cWovOWZBckd4SWlySnY2cEV5eEZud0ZkRVZmN2pJNWZmNjVubzZoWTdSYi93?=
 =?utf-8?B?Z2g5TXJpUnh0SytSU0hBSSt6MEk2Ynovd284eFh5cVR1NjRDZmRKUHZjZEFm?=
 =?utf-8?B?RDRPc1MveWFzS2YwSUZnVGE1UXh5NWtCRzRMaGhyWjBTbjZPUVA0aVlKejF1?=
 =?utf-8?B?SFdWSURDS0N0UmFJL2hSUDYvOTAvVjRjRWEwLzJOTVhyS0ZwVEJGSkpsWnV5?=
 =?utf-8?B?WllVVWk1UHpuYkRFSjRlc2psbDh3T0QyVXdTb2ptQVJ5WEIrVEU4RkttSE80?=
 =?utf-8?B?aFRyRlJ6K1BzNGlRWGxLb2NmRUk3b3A5L0Y2VHBEUHdVcDRZdzFCdU44TEt6?=
 =?utf-8?B?OXJxNExGa21RYklaNFNrcDNkRHUrMVl5bXg1RGpIS3BnTGhralhldmluY2Fu?=
 =?utf-8?B?b3F2ZkhsY0pKV1EwVlhNdTJQU3F0ZUMxTExvTW5XbDVyeWZlbDZjY3hnOGtR?=
 =?utf-8?B?MXptTjZkdjNZSFgwcy9MVSs2V3RXdXdldDhtVlZCcWFsRW1NMHBORkpsUUhM?=
 =?utf-8?B?VU1vLzlLUUg1MVJlSlBjbkR2ejRvbVdLQUN6REtzOXpKZ2JjVUJzYTJZWTdh?=
 =?utf-8?B?dHRIKzh3Z0g1UkpINzFYKzZXdG9ObDVlWUdTWFJWb2FjTTEyejNndzV2bFdz?=
 =?utf-8?B?VktTQXVwdnNpVVRpeDR1MmFQMzRGMXJZNVZObjRDVndOazl4S2tYcGdKRlN3?=
 =?utf-8?B?bjJHaGdzcWVXamdYVVl5YWVqa1N6VVR4cjZ1YVYremlHdHFialpHQXBGemMv?=
 =?utf-8?B?SVcwQ21raFRJTFVCazlFeVhTTzJzalZaSS9uN3pCMVpmK2VTcTJ6Umh4NDJy?=
 =?utf-8?B?S3JlcEN1UDVxQUNFN290U3hNU2gwTklORzNrOGwwcXFDS3hnZyt5STB2RXFR?=
 =?utf-8?B?QzZDNUx6VlkxTFVZL2cwdTBFSzNIdEd3SXlIVXBRak9sNjFQamNGclVJd1dn?=
 =?utf-8?B?ZjQ1OFhGdjJVVmU4YnVDeDkwV2dHYm83Vkc1SmNLNk9ENW1lR0JiUm0rRjdO?=
 =?utf-8?B?Wk9maExpOCtITHVJUzZvNnVCWkxNcHhLSERIa1c1aUNOOUV3M05Ed0U0eGlE?=
 =?utf-8?B?RlVqc05MdzdBUFJUK25mS09BOURzc2tIMWdRYnozMjhxVi9GZmQ5NVFwZ0Fo?=
 =?utf-8?Q?NiRhS3MuGkGCm2VtvK2i5OjE8cjMPs1eftcv5?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a48a425f-c498-4a03-c896-08df5d1fcc6d
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:58:46.6939
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ziJr9dEV7CwCS30fbovB/SD9eAPbjVEfPa/srTR7VYo5J00Nn7zoHzUaW/+/lgTPGv+t0wb0KRNGjUNjfiFjnJCIgWz99QYgqLD7BWvbHBv2ybFVRGp3BTZn6IyUGX1U
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB12293

From: Frank Li <Frank.Li@nxp.com>

Since commit 6ad1b49cc30d ("dmaengine: add union chan_dev for
dma_chan::dev for clarity"), 'dev' is being renamed to 'chan_dev'.

Use dmaengine_chan_dev() to access DMA engine internal data structures
instead of dereferencing dma_chan::dev directly.

Signed-off-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/ioat/sysfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/ioat/sysfs.c b/drivers/dma/ioat/sysfs.c
index ec5a90c7adede..8a917c4ba97da 100644
--- a/drivers/dma/ioat/sysfs.c
+++ b/drivers/dma/ioat/sysfs.c
@@ -85,7 +85,7 @@ void ioat_kobject_add(struct ioatdma_device *ioat_dma, const struct kobj_type *t
 
 	list_for_each_entry(c, &dma->channels, device_node) {
 		struct ioatdma_chan *ioat_chan = to_ioat_chan(c);
-		struct kobject *parent = &c->dev->device.kobj;
+		struct kobject *parent = &dmaengine_chan_dev(c)->kobj;
 		int err;
 
 		err = kobject_init_and_add(&ioat_chan->kobj, type,

-- 
2.43.0

