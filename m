Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.121
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653506;
	b=XiY1tfGf1frh2r2uNR0PWwc6q5OMVf4aBUBPGG/RM7V4ml8DvV6wCcArejU3Vx5thkFy
	 ryyBfOYO3NLi9kh04tbtNsF+/5jBCd7IcSrOn+FXVwJw4CxhS3dqK0aadLOZ19cH7aOwV
	 rnX3/ipIMWpqNrh/vtKlOKIosuPUiGkdQmE3rtXyhPnr6rt6c0Saqap3LkxdjSXqDO17h
	 eM5+AAx6XTUShwWTlubwVpXSb/RREON46Svzf5Pqbcfun7utViNaRperP6Gcfb7OyligA
	 +IcvrABu+zD7zjrF9s1/atY1t8tUQF5zP2FsWNZgNvwPoB48iofuqLt6rt08ZNGweew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653506;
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
	bh=tZVnu5vZ9t4MYEJmsXahE365eueyW3pvVMpwdP+CUA8=;
	b=DLzN7f9PWt1HpE0WeTEvu2OeDzCHHLEwuVnwESsdNj3IxTVbYhFJN83XyOm4pgY59HmL
	 cjb7hvDVKD7idSSebGdoe5loHsrLc8VnMsFKxhnEyHdr9s9W3hZfSi3fKjG8Dldzz9kcJ
	 MAe93wPKDq4McyDLQ6z+xiSF49rsqIakL5amAIQ0IofudEuQXj8eVBl8ujCt7WWaKpwIB
	 A8ZfXQVz9okU+ntZ8og41mzFJgQNIv6BwGmoTkZ0mKo8SQGBy4ozdmRfNSe3o1WaT4zKF
	 IqIL4LMxeahtxefahGXWsn0UIkM8UPa+14s0vpHRmSLXCvybL7NVPLTqk9Obzkpj6AA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=lwsJ6X4l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.121
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021121.outbound.protection.outlook.com [40.107.74.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA80606A322
	for <ntb@lists.linux.dev>; Mon,  7 Dec 2026 14:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA80606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=lwsJ6X4l
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q9iCp8++YVinwFhH7TkOcJUfoGyeTuA2kCBfUDWSZudaJZa04WcafshqVqsNhAmNN3TiVu1BBrsUHfa1C27YZfM1LuS+ee7Y42uZvf0L6H6EgUmdhNdfrwrjUS8sZe6dzf7QxTtwpxUI8dbkTMLx6EXG89pV1wRX+gmBDM1WfovigAX5jHvoPLzR89tXLQ89vQU9wcwnS6Ih+j+oR9ParPP5iIigFBdp4UeFdTpSdW0wPkAxbMGvmfxBWiAge36dT29ggUNU5H2t7vhwKE+qQ9Ul3gcy56svXIUB+yZz1T+zerm6vkqr/wLsz4QhjUzmHIaLWmu07DKJ3IYBqVuLlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tZVnu5vZ9t4MYEJmsXahE365eueyW3pvVMpwdP+CUA8=;
 b=IoGtvjQ9tIQ3tPUTi7t9WMFFiwfgMZBXtD7Nhg1wrWeOOjyoAt5lOowvMm7ktA+K7DPqTw0xyMr+CXmJ83rN9WBcAq0sgZ0vyu5It1obivvLVaoOktEseJEglVoWVyl+8tYYVyWwoODHzxPCff1TQN2xSFjsrgGsgDEnubL8eUsUx8RoQYXqPFMTBQDNmFzMhbOOZOEsUlAGCbNHfMrAoh/sdPU+v1lcU06g3bFELd/kaT1vLrahHecx4pKrM6d1MqouElXXYq/+6Vj0aP3K6B2CIbKEAtwnUC40l2JEnJYX7MOS6FibP9yXDux28Uh3xSEww0AG1MQAIch0PWF++w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tZVnu5vZ9t4MYEJmsXahE365eueyW3pvVMpwdP+CUA8=;
 b=lwsJ6X4la969XipGeJqT93+6lnUOBji4Vv6dKFdiuIJGyNZJWFrepGuOVTf/FIw9M/iT9C9I6t93O60bN6mCXg5bV2IXrZSe+ukE20TVWd/p1HQovoARaCIrFv/Jh7MMEfVGxkgNkczXUILJMV64Ahv1WOazPUqQgEH7hlo5Kt4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TY5P286MB464772.JPNP286.PROD.OUTLOOK.COM (2603:1096:403:52b::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:25:02 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:25:02 +0000
Date: Mon, 7 Dec 2026 23:25:00 +0900
From: Koichiro Den <den@valinux.co.jp>
To: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
Cc: Jon Mason <jdmason@kudzu.us>, Dave Jiang <dave.jiang@intel.com>, 
	Allen Hubbe <allenbh@gmail.com>, Logan Gunthorpe <logang@deltatee.com>, 
	Frank Li <Frank.Li@kernel.org>, ntb@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/3] NTB: ntb_transport: Lost link-up after a late
 link cleanup
Message-ID: <axa_BkalxhmrR1nb@z790sl>
References: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
X-ClientProxiedBy: TYCP286CA0290.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c8::7) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|TY5P286MB464772:EE_
X-MS-Office365-Filtering-Correlation-Id: e4d62b27-ac4a-417c-6585-08df546de14f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|376014|23010399003|366016|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261026135527099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|18002099003|22082099003|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	/+P89ZxIKdw5AJUPG01W3lBrXzHWjd1EkOqJ8jAel7sMkyo27AnJFq5GJ7Xqb8z+vI1A+VFlUgclZzjMdbGM2dpcRkMVOy7XSPPcg+cyExhNFiyhH1eoe8z/nwHsC10VcrqO6baVlaFhWrVViysGJVri0cUUKuW8eWdL6ryReFidGRWV4d7zPmtCdQLb7lch0th2IsJvG7BXaQ4lGBkz3oRF7FRobHEGYzV1eL2cfp1juWhDCShGxcG+aFrZbv4qsPioQnUSOjaWVUOxP5NGajwVUQtaJ7MHSH6M0AkWuh/rFFsklXHALjbOnwQ/88xneDuDV2fCTz9X868ZVZuEeuPE99iXVkDODfL3ZGn1A2eYQ5NrbAo8tQyKvRdxjieWzaYT7DWBCxvHOtt9SIvvF+2SFLjA1Ac1oeAm1rSMWcyocbpJt3Zk011NaSBrth2NhFpAdgsaHBZQwCPyuDEE7NcJG4jbQhrOC3ELv/NU4hfB8M7QQHb86CRpw2vB6IdoKAScDkam05z7X3IfpW4B26nOoRtIjcjSf8X3hPcZS3bTXQwG7AkhmEzd0mJ3IduwZB3/pYan0AmK/lh3Ek6/FHZweLRufdUtUpMpW1c9GouoZcmutI5A4xCtryl8JfJk
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(23010399003)(366016)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261026135527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zqoibg9JSAY0Dt2d4qTOi2yTFurab2qKp+5zbzpTtkKpVQRV1+MYAHkmZv8c?=
 =?us-ascii?Q?1oHuDS2P7bgZSlUBn7I++G0tWbngzkLTVxJ5uLcWCUvJ2B+DJQ5ITtb/uipr?=
 =?us-ascii?Q?3RFzmN3V0GqPYVTF0jE63Pe+mTZl0C5vooI5Pfy6wzbyJlS35g/9c0Q42jB9?=
 =?us-ascii?Q?yscihrmDL3r48ziMEIYT70iXoJ8IanIIrBPBVdgpQFnahljl3av7FVTXELf+?=
 =?us-ascii?Q?zpTTReFXaI4YWmDe3yQF4+lYTKxlo659FUsahkqx05I/kxC6ijsjAspfcUPY?=
 =?us-ascii?Q?yDJqDtgwdteznJMxMJz2fvYcDPyyr8CDlVrIkExCM0JXIv2iqIHcc8iGb/XK?=
 =?us-ascii?Q?g/CXUi0qkLBLu70GT/u99NTcz40Av20k9UeuRT0Pab6/jc/eKP2/cRrlLT3T?=
 =?us-ascii?Q?Gpjbzk5ZmDSPU0wyuhefu2HdkOsVYtSeqNJG/BLEY4MnX5IQh9YWqMAqap30?=
 =?us-ascii?Q?BHLT+kyavN9zMLWpVg5I0MBIpQX0Vo+CmY7bKfHRXzxv1lVzFTyqB6R5dBr/?=
 =?us-ascii?Q?e0d8HnCCRNUliycv8Xbyen2ewnVLOLd8lwnhoGRd3sJ6FvSWJ0g5BFIZ33d1?=
 =?us-ascii?Q?JXcwNgP97LxXls5YEI3e5XwzLHxu2GVyjLEy/f/uP3LqutHuGyJou2ggsNSl?=
 =?us-ascii?Q?a511w2xMILutAke10AI47THmQvoAQD3oGnBiVnDkJxQKrCjaRL3fZF/+A/VN?=
 =?us-ascii?Q?BCCdUPmJlQxp/p4CaJq+vjd78ytqmhQZoJs0TooEMGsZLKcVCiUnau0FPj8w?=
 =?us-ascii?Q?y1yaX+AjOsIfTYnY4uxoK8vgVV2CJPOvEd0SIJpLlJeoZPHiI61EYh9/1Ejh?=
 =?us-ascii?Q?HWGby3YDsuFZSJbI4NALd4lRN4Ed1Ui+E+PKQu4wVgEpoqEL8DwOpdHnUu1G?=
 =?us-ascii?Q?bWQi33pB2KXGgk/4/CC+OSucp8uJiZpELRVEanGhTBwqTG1q8vhDVnwnRyk6?=
 =?us-ascii?Q?0SUi1Hu6MH0X8T9W9/Z2XPbmGgwWjqidN9XdaQWc4PYiXA0qCURFKi/Ew/Le?=
 =?us-ascii?Q?v6KfQS9RcBcDkZZy0FejrU/GqZFeMgl2NPmIzfPqkWJgjDkD5P5FS2CJZwzH?=
 =?us-ascii?Q?SHc1xjp+HjDotYSxi9Rp5B0gQ5j2jesxINhISmQ9hvPz77xeF+RFG8XEKvOa?=
 =?us-ascii?Q?6whnKEATCkBvaA72d5pUcvZ+1uLgC1HSutFUE+Nq4mrgaAN31MKsnqQ1LcGq?=
 =?us-ascii?Q?kxKlwe72CRlXbWXjn5NqIvOvGHywyi395lvk7zqJyDwnpDhNBa4qxLuTc2Wd?=
 =?us-ascii?Q?kUuMkhz3K7tuUQ+7D0Kx+cMaB2g7HKr8mwm4OgheUog5kZO6YlAov/3iGOfh?=
 =?us-ascii?Q?JgfTZSvCWgjs3JM9bUtsryc7tN7S1cYOCaqPitmlVVxENlx7HTssUQ53lUtA?=
 =?us-ascii?Q?sfgNusIDXx7sOMKkQjA+FGtAZ1IeptgTVNPXRVzUIc6FbDefyEeVdLwmEBJX?=
 =?us-ascii?Q?JyVX1ZuI8vdbs6IDZ4LJkUqyjadcQT6HSvbEL75rvLM2cI6XYST7NvfZ9LbA?=
 =?us-ascii?Q?tUHomxceNDu77GLFJwgEuQZPo0rjv3EW14BLjmBw0amrP5f58OON1YbeLGng?=
 =?us-ascii?Q?GfpANtIuocaLzU9SdH0A+sldtGOhJkWDUnBf3L+GZ2Z6du8mjiK5wYGyVQq1?=
 =?us-ascii?Q?90nsSPril/dor0mM8CDQLV5akmRpDUD0MBI0vTwlrn9v9FBU3CT8gTJukkO5?=
 =?us-ascii?Q?Q9nAv3e5IV7UT+geuqJuaKFY12P6MRCa5/O4Bah9Z8lXfNck1HAJW7BnQw/v?=
 =?us-ascii?Q?ydOehh1s372U7VfMvGXrlMwyLj4zudK2CRnCj4rqiaBwofV+wm73?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: e4d62b27-ac4a-417c-6585-08df546de14f
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:25:01.9632
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wzJA6x0e0yNLkBASWF9q31uXpnwerVPnkXJUsbM9B4BladBH5zPHKbjrnQcI0QrgjWuqgLCh51wYN98KLEkNQA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY5P286MB464772

On Sun, Dec 06, 2026 at 10:09:56AM +0300, Oguzhan KAYNAK wrote:
> ntb_transport can stay link-down after both sides have loaded it. The
> event at probe time sees the link down and queues link_cleanup; the
> peer's link-up queues link_work; if the cleanup runs after that, it
> either cancels link_work, or tears the new link down, or clears the
> scratchpads while the peer writes them. In each case nothing sets the
> link up again until the next link event.
> 
> 1/3 orders the two works: link_work does nothing while a link-down's
> cleanup is pending, and the cleanup queues link_work when it is done.
> 2/3 retries link setup on a zero peer MW size instead of giving up.
> 3/3 keeps the scratchpads (except QP_LINKS) in a cleanup before the
> first link-up, so it does not clear what the peer is already writing
> for this link.
> 
> What this does not cover, and why it is an RFC: after the link has been
> up, a cleanup still clears all scratchpads and can do so while the peer
> rewrites them on a real bounce. The peer keeps retrying until it reads
> ours, so with 1/3 and 2/3 it normally writes them again, but a clear
> between its last write and its read would leave us with an incomplete
> set; and a clear between the high and low halves of an MW size gives a
> wrong non-zero size for windows of 4 GiB or more, which 2/3 does not
> catch. I did not see either in testing. Also, 3/3 assumes the
> scratchpads hold nothing from an earlier link at probe time, normally
> true after our ntb_transport_free() or a device reset but not after a
> crash or kexec. A clear at probe while the link is still down would
> cover that, unless the peer can write them then. Closing all of this
> seems to need a change to the handshake (a generation number, or
> clearing on the link-down event itself); I would like to hear which
> direction you prefer.

FWIW, ideally I'd go with the generation number approach, but I suspect that
would take a fair bit of rework around ntb_transport_link_work(). I wonder
how much of v1 would carry over in that case.
Anyhow I'd be interested to hear from Jon, Dave or Allen on this too.

Best regards,
Koichiro Den

> 
> This applies on top of Koichiro Den's "[PATCH v4 00/15] NTB:
> ntb_transport: Miscellaneous fixes" [1], which reworks the same
> functions; the race is older than that series. Not for stable as is.
> 
> Tested on two KVM guests joined by an emulated NTB device (qemu-ntb
> [2]), not on NTB hardware: guest A loads ntb_transport, guest B 0-30
> ms later; the link must come up within 10 s. A test-only change [3]
> delays the cleanup work by 200 ms to force the order; kprobe traces
> (ktrace=1 in [3]) tell the rounds in which the cleanup ran after the
> link-up event on A:
> 
>                      rounds   cleanup after   link came up in
>                               link-up         those rounds
>   v4 series              30   10              0
>   + this series         100   100             100
> 
> With the v4 series the 10 window rounds were the only failures; with
> this series all 100 rounds came up. Without the delay, with four
> busy-loop processes on A while it loads, the link did not come up in 4
> of 560 rounds with the v4 series and in 3 of 115 rounds without it
> (short runs: without the v4 series the guests stop at the removal-time
> bugs it fixes). With this series 200 such rounds all came up; such runs
> hit the window only once or twice in 200 rounds, so the forced runs are
> the real test. With this series the unbind-under-load test (use_dma=1)
> and the load/unload test (use_dma=1 and 0) in [3] pass, 100 rounds
> each.
> 
> AI (Claude) was used to write and run the tests and to write the
> reports; I ran the tests and confirmed the results.
> 
> [1] https://lore.kernel.org/r/20261127020533.2481725-1-den@valinux.co.jp/
> [2] https://github.com/oguzhankynk/qemu-ntb
> [3] https://github.com/oguzhankynk/qemu-ntb/blob/ntb-transport-teardown/docs/transport-teardown.md
> 
> Oguzhan KAYNAK (3):
>   NTB: ntb_transport: Run a pending link cleanup before the next link
>     setup
>   NTB: ntb_transport: Retry link setup on a zero peer MW size
>   NTB: ntb_transport: Keep scratchpads in a cleanup before first link-up
> 
>  drivers/ntb/ntb_transport.c | 60 +++++++++++++++++++++++++++++++++----
>  1 file changed, 54 insertions(+), 6 deletions(-)
> 
> 
> base-commit: 0aa2e6bc39f17e1199345aaf21278e3ea25e6036
> prerequisite-patch-id: b954941a7a66ae77636ddc401305db31689138c9
> prerequisite-patch-id: e6ed5be0fbead6a3c00bbc42153eabcaf42d11fb
> prerequisite-patch-id: 3f510b83fbf9240c64ea6115de25ac8ef8642529
> prerequisite-patch-id: 8a4e919a25055c8f3bbed01def07b5bfbbcc25fb
> prerequisite-patch-id: 4145d6956e9f03f3c425f093b68f6b617290302b
> prerequisite-patch-id: a83d11a915d2edd5ee5ffb82f7656cda47161545
> prerequisite-patch-id: 06ff83ea4246b902816f01268849e6f5edc7cf64
> prerequisite-patch-id: 1add4889fcfc25e4e111c0103ca947ad301e2e4c
> prerequisite-patch-id: cdfac2a4b47b92c9b5c454dbd047577284190c94
> prerequisite-patch-id: 1bafe7eb5b5db9a3fe355162d6ac30d3cc77507e
> prerequisite-patch-id: 050f5390a0004e80e56187512162195e657dda36
> prerequisite-patch-id: 369b25058434db698967792ac21df54d0f6a4dd3
> prerequisite-patch-id: 91c68f035371cd778436877a73afba71e07ae881
> prerequisite-patch-id: 8e043b113b4d5538a30c4df4babc1d70ba227474
> prerequisite-patch-id: bd22304fa63b345a852032f369fa98bc19e7b2ab
> -- 
> 2.34.1
> 
