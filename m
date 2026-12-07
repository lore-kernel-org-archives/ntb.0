Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796652781;
	b=3+kWyYD3Htv7TqgkddBXosqLjCEp02aVl3U2UecjaKWcRop2/D6faR8sAcYtIPiWAa8I
	 qHSA2nXLapZSWIOPm33GWks5wBHeXMOVeSc3qJx5SoeYJNwllMQLCXdiKVpBIDYmrFQEc
	 Y9CjUwlnf9gjKJr1i273supSHh3f4JBitzpPpDj9GTIqUdbkUgMBXrWcDk4oXmxFo4e17
	 6leHmvxIPZ5aAKW6w0iiXGH37P7lLVwD7F7Q/afD3q+/yqGsza8RvH/RZXbFWnNRYtvPJ
	 CxVc4BDKuv34Hv20Y2l4xRuZwwl//O1In4flvk3fcXOh83KrLW5dkig1SjISb/umRoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652781;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=D1BbrTiPWVduA9BvbQbCwR2OtuPC6CTx+9PlOY7oYzI=;
	b=Z6c1Ib0vbJ9B0s3O+QAOJwXd+RconFRIpH6v3AmKuJxPKYCSG9geQr+YMNmOQTu5IbDl
	 Q0qmq2tWOVa5GzMr8lCVJNPsA/qv8dHmFhaTlcFfC7BbSZThhtMKcRtpVeG8waIgrmeYB
	 JfdHbMu3iz1DYAOHalZTClywToiUpJqzfbMI2DVkNYbs75YdnhDaNrO1E4follEM7/aCz
	 RGfcHSuoZ9GDGwPEo5GAVSLT0iT6elPbqZecl3UxGXztL1DHNMST4dtUFqJvW4p9rQDSe
	 vmCDsW7IROREKnybpojIJl9xyDPl0nBEAEN2WoAUdLTWkN+RfVusmaAsk484wQiGEkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=qJKqrGAr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.131
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11021131.outbound.protection.outlook.com [52.101.125.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B9FB606A31D
	for <ntb@lists.linux.dev>; Mon,  7 Dec 2026 14:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B9FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=qJKqrGAr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=np3uNreWq6Nyp+vLYath7rpzA9V5y/dMjZz4qX95maNIWNXkz13SIcWq5HRQnQOqw6xjfTNb3+ZgoveqR/pUhjt4MR870IItQZWXsee2M9STsNMw4I1ETX8hE0BSQAoQ7GG/E0O2/jNQoZ6d51GS8O5oWJHpmLS43h8JTtI1po3KB1vv3GVHVwKCajGcXK/CWC6KA6LWpQNAfkk9d80KLCBetKxldJOgdkmp8zvfJqk71K8/aYJ2fkbcUhQNpcRNArkRoH+q8Iy6tN8DtTtbkQcLEZKwV3Q/vYtyn+CfYovhUC//WDGeHcjDcEuHV080ckjRn4bn3Q+oumQmVeJ/uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D1BbrTiPWVduA9BvbQbCwR2OtuPC6CTx+9PlOY7oYzI=;
 b=GBzLRlucGyBTnwKtgNwqfuHcW2woQvg0RlK1xyCkgfhnPulu0lcCXEUZ4HdldHrLD7PvUg3tA1CBaAvlvH6M/+yiuk4z9LtbsLyLbglkEUWVbMKVEESlIRrf4ENDAflvBtkvdQ0RfBM8Rj3eDIAcnXrEhKaoq2yX+Ds5lAeZCmNFXmcznoYDOOHE4ihDLZA8KK99B3e0Wj52PBD8ko9djOEls7NcsKmBi1l94I3DHU6eX659wDzyNVZ6PQm+oDmHVGKkHHePPlddwllTISBYzNyY8U0rZG/mfh/i1PU3Vn/2MPnu2RTXLej6kdgSzdHHdTT75N8ksyQolwgzVaksfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D1BbrTiPWVduA9BvbQbCwR2OtuPC6CTx+9PlOY7oYzI=;
 b=qJKqrGArueeC8vDVYvmWYXkX3vPiaL2zMOEHnAxUMtPJj2qhxmq6z0ueyj8YS6DDD6OcocnfzLb5viw+Ryoy6utNVmdspird0X0HRsj7m9yp3NTFdx6zRo0cHvF1y+AXVJz6x9LiOG9kz/YEfOYr5+OPrlaF4NgHQqwptmHDZ+Y=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYWP286MB3648.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:3f3::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:12:55 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:12:55 +0000
Date: Mon, 7 Dec 2026 23:12:54 +0900
From: Koichiro Den <den@valinux.co.jp>
To: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
Cc: Jon Mason <jdmason@kudzu.us>, Dave Jiang <dave.jiang@intel.com>, 
	Allen Hubbe <allenbh@gmail.com>, Frank Li <Frank.Li@kernel.org>, 
	Logan Gunthorpe <logang@deltatee.com>, fuyuanli <fuyuanli0722@gmail.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Nicholas Bellinger <nab@linux-iscsi.org>, 
	Joey Zhang <joey.zhang@microchip.com>, ntb@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v4 00/15] NTB: ntb_transport: Miscellaneous fixes
Message-ID: <axa6Pk53sEhBUTnQ@z790sl>
References: <20261127020533.2481725-1-den@valinux.co.jp>
 <20261206071501.10871-1-kaynak.oguzhan0@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206071501.10871-1-kaynak.oguzhan0@gmail.com>
X-ClientProxiedBy: TYZPR01CA0014.apcprd01.prod.exchangelabs.com
 (2603:1096:400:361::9) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:325::11)
X-Mailing-List: ntb@lists.linux.dev
List-Id: <ntb.lists.linux.dev>
List-Post: <mailto:ntb@lists.linux.dev>
List-Help: <mailto:ntb+help@lists.linux.dev>
List-Subscribe: <mailto:ntb+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntb+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntb+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|TYWP286MB3648:EE_
X-MS-Office365-Filtering-Correlation-Id: 4de0b75a-c124-44d6-8bc3-08df546c3049
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|23010399003|1800799024|10070799003|4143699003|261009223027099003|22082099003|18002099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	CGcO+PnTMJWUidD0KqxkKKAMp0XHVwFHi8Q/Bh+VwG5Fao2fJSL5l9JQ9tbFgh2g7nxhOaCix3NId3JAU3U+0W0SCVpnUovFi+6QX26LFROTUDB509TpOPyiG0EmxhrgzdSW1y86q47JOjO/OsjKHgIphAwmLElFcSiUZNtCQdLdRb0VXHAhYnxJSooe3yh8B1Ubti8liZY18sMNFyjPi6z0PiSylQnDCWmp2seJwUQXzuLyxhuktY6Fy6zbxYscHWpIOEGo8f47n1z9trbReRIk+kYKAy/1fVTqzCUeU+Ok1+ThbWVl0Xw0qoohGKIuYqfdk5SJTXjviDVHay4UtFGBEqN6ayM+a0jURHFxpMh/fdhqFUuySgS9igWQz4JLsnu/Y57jy6gZPOhmSyH7167p/0jfR5o//tnGsYEZRv7fIO6a+jQ/zIiN2qipr0QDtcwyqqogevt3K8G/iZhRFgyyVOlhFj6F0DV4HGXsm/ZFtX1hDS+tLx1Kb0aZnGkaVMjjjS+AP90mDP6x7a3W/6dIJboXV18NiDygRGDFT/KjHYW00Ds6VtrQMwb7w4ZyrBJew2uQndpqiPpUdSqgK4VR8+LeohZ7a+ngzQfzHCg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(23010399003)(1800799024)(10070799003)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ZYLp6ReGo9Z+RbuslPtDbiB8Gs4E45CvsAB67GoPDEIiIt0NF682iml25LWj?=
 =?us-ascii?Q?ohjFaNVKPcvCf8Fouw1C3ATVwDGN6modHJbaN5IpwjCCymol9/jroNxy30v/?=
 =?us-ascii?Q?Hoxbrprbmae16ImEvHqRiuC2j5Mv7cgbv98ULn3OzzoBQXE9kUoKCICoOIj4?=
 =?us-ascii?Q?45jnpP7Ooo6WhSzYCzajyYq5HtwToCaK4/WlNuk4x4DPfN3ihX4RZsPME0oF?=
 =?us-ascii?Q?ie58iXHlU/V7LjMliKalOwQdDi6hxKeDwaoCK+lUnl5IPJ2I8tv1jjYN55Hc?=
 =?us-ascii?Q?PNWutRFrWr5ANoQfwd5dmBM3P+Dge5ZYqd72zLyhCUn73PogYoNjicw5Mj3L?=
 =?us-ascii?Q?Rx+FeRCRFEs9zCnsahKQbJ0MQMcDrEYKGea/8cxxbyl02lOrjM8XCJrz8Dv8?=
 =?us-ascii?Q?WwwMzCYwOQ8q4NPxbFn6/GPdoui2aYhATsNyWYK2fb8L8ovhFMwThUG4uPkC?=
 =?us-ascii?Q?5cGvnraywFlinaI05ExRax9lxIe4PGZ3K060dHHk8VvMfV/+qroQEFpiPYWj?=
 =?us-ascii?Q?r4lLrf6t1pekB0iaIGPV7xQDChG6VUqslGtq/HbmQ56OmIgFOTAyN/Q4lbEd?=
 =?us-ascii?Q?bNsrpTfGI83LOazybj4UWxBFPc+9TDEWz38Fn/1fhjQbIvd6NzvGtZYl7Q6n?=
 =?us-ascii?Q?vqxhvFLOaQzsMCl24OT1xEAAMkZdt3i7XLcH2GV5fvPsiXKeDx5tpueFB+tR?=
 =?us-ascii?Q?6OerRWbX+oJlCnffgycMGYoijErVSBkhj7KuQgRp11HzGBZXa4hXLO8Ir/Ez?=
 =?us-ascii?Q?XAtbzDku+vbre547Z73QyeKP8eECkFj+RqmxbiLgpdUh5tTb5jYKq+FJHG7i?=
 =?us-ascii?Q?Er33c9T9zkY+HwJWBQf7D8Q/knK2fsmcWSF5EHj86p/h+3lYMKM7BC6xIi7A?=
 =?us-ascii?Q?7Af9wNWAQpHAeSSoQ8ha4skUNm/y/E/NTkTA/Qpo5uKaOw0To/VIrU7D9t9L?=
 =?us-ascii?Q?R5q7AkK6Na9pW+AoWOiQoX1kFz4aXmLpVE+1BXlIeZWD5jtu/ZLRDZ3BWhds?=
 =?us-ascii?Q?xfbGwRAtMkjJZWuh4Ae/6NEtroAJ7RXMhZaEm/yA2XS6+KEtV3B+ZVqTA26I?=
 =?us-ascii?Q?yZW3/gdZuOY+5lpZUKBPD0UBIrDCkRP3pI6EVG9li4LgJMZBZlJ6ctVROUqV?=
 =?us-ascii?Q?yAI+srPaTSKWumWaqanriSRlLpk4uXrfXUnMKVXfYjiPbnFPLHYeJ4ZtZYpN?=
 =?us-ascii?Q?5/Dosb3v8Dbqyb8XTW4n1coZYNhUPCT09dIEECb5ldTlLCQHS2n5LrRz1mkB?=
 =?us-ascii?Q?XR4mazK4Sn+hVMvzz5z4exoumAImqAg0KHKVPzrMSGOyJHWk/AAJLQWwHgrl?=
 =?us-ascii?Q?hMkOAaehp3V0WavCNXiUzRPqotzrIm5SzilxQ4aNACv9e3dRRk/6PX6Sk0gL?=
 =?us-ascii?Q?xUthA3si4vmFvPlFB3Jw/p+uSknkhwUTzCfDYHxwuHjYwAHAObATkepV0LM6?=
 =?us-ascii?Q?zWkBgobKqXARZyMzlMJo3Sz2dTJAgi2ICJr3aHPSRhWJh8ZNohYMQT0bs1Po?=
 =?us-ascii?Q?8o1QD4f8wR71CSGLh3Gn4yRHHnzgj5nE094FVW9YezT+XjF9Jm9NED/Btv8O?=
 =?us-ascii?Q?YOkucft99hmLq3Qr2rkNS3pTXXIEyX8/EZsUmM/llMeGYH7Q22vgPQ03/Hxu?=
 =?us-ascii?Q?qQ1PzOwyjKTYNOf6Dtid8uEPzKXuloGfRhs20zhx/ElAJTHU589mVSpztLzy?=
 =?us-ascii?Q?kVpHFViO2PbxszrB/VkaKholz0jB/11FSan8l2gxw5D8bCkp4wVEuZTrEnr0?=
 =?us-ascii?Q?yfC9pm6/73Ap91UMlYu6YMgsPamQUoXN2q4nvref1WM7SqZNxwRg?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 4de0b75a-c124-44d6-8bc3-08df546c3049
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:12:55.4526
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PkyS/Q9XCJ22Bz23HzGY/I0PDH9DKZ0NgBeZDqfUL0FtnmgZGsIaDHpzvbYGuFmBQgumSe/2JWlQ5ujG01EHxg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWP286MB3648

On Sun, Dec 06, 2026 at 10:15:01AM +0300, Oguzhan KAYNAK wrote:
> On Fri, Nov 27, 2026 at 11:05:18AM +0900, Koichiro Den wrote:
> > This series attempts to fix miscellaneous issues in ntb_transport.
> 
> Tested on x86_64/KVM: two guests joined by an emulated NTB device
> (qemu-ntb [1]), ntb_netdev over ntb_transport, use_dma=0 and 1,
> ntb-next 0aa2e6bc39f1 with KASAN and lockdep.
> 
> Without the series I hit (matched to the patches by their changelogs;
> the leak and the transport-context use-after-free under patch 15 also
> checked with patches 1-14 only):
> - patch 1: debugfs "already exists" on rebind
> - patch 4: the link_work/link_cleanup deadlock (lockdep + hung task)
> - patch 10: KASAN in ntb_transport_rxc_db() during unbind
> - patch 13, step 3-(B): KASAN in ntb_qp_link_down_reset()
> - patch 15: KASAN in ntb_transport_tx_free_entry() (via the DMA
>   completion callback), an RX skb leak (below), and a use-after-free
>   of the transport context in ntb_transport_link_cleanup_work()
>   during rmmod
> 
> The leak: unbinding ntb_transport while ntb_netdev is bound logs
> "Freeing item from non-empty rx_pend_q" 100 times per unbind.
> ntb_transport_free() frees the queues before ntb_bus_remove() removes
> ntb_netdev, and ntb_transport_free_queue() frees the entries but not
> the skbs ntb_netdev posted, so ntb_netdev cannot take them back with
> ntb_transport_rx_remove(). SUnreclaim on that side went from 39 MB
> before the first unbind to 589 MB after 41, about 13 MB per unbind.
> With patches 1-14 it still grows (39 MB to 309 MB after 19 unbinds);
> with patch 15 it does not. This is not in the patch 15 changelog;
> maybe worth a line.
> 
> With the series:
> - patch 1 test and step 3-(B): pass, 11 of 11 runs for 3-(B)
> - unbind under load: 100 rounds with use_dma=0 (SUnreclaim stays
>   between 61 and 72 MB), 667 with use_dma=1 (in 10 runs; 3 of them
>   stopped early on the link-up race below, 2 on a stall of the test
>   script that has since been fixed)
> - load/unload churn: 150 rounds with use_dma=0, 100 with use_dma=1
> - no KASAN, lockdep or hung task report in any of these runs
> 
> While testing I also hit an older race, not caused by this series: the
> link sometimes does not come up after both sides load ntb_transport,
> when the link cleanup queued at probe time runs after the peer's
> link-up. I am handling it separately, details and an RFC in [3].
> 
> Tests and the failure reports: [2]
> 
> [1] https://github.com/oguzhankynk/qemu-ntb
> [2] https://github.com/oguzhankynk/qemu-ntb/blob/ntb-transport-teardown/docs/transport-teardown.md
> [3] https://lore.kernel.org/r/20261206070959.8519-1-kaynak.oguzhan0@gmail.com/
> 
> Tested-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>

Hi Oguzhan,

Thanks for all the testing!

Best regards,
Koichiro Den
